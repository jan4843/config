const exports = (await Promise.all(performance.getEntriesByType('resource')
    .filter(entry => /steamloopback\.host\/.*\.js(\?|$)/.test(entry.name))
    .map(entry => import(entry.name))))
    .flatMap(Object.values);

const findExport = predicate => exports.find(e => {
    try {
        return predicate(e);
    } catch {}
});

const findCommonJS = name => findExport(e => e.toString().includes('exports:{}') && e()[name])();
const React = findCommonJS('useState');
const jsxRuntime = findCommonJS('jsxs');

const showModalRaw = findExport(e => e.toString().includes('props.bDisableBackgroundDismiss') && !e.prototype.Cancel);
const ConfirmModal = findExport(e => e.toString().includes('bUpdateDisabled') && e.toString().includes('onGamepadCancel'));
const ScrollPanel = findExport(e => e.render.toString().includes('scrollDirection'));
const useGamepadScroll = findExport(e => e.toString().includes('ScrollOnGamepadDirection'));
const Icons = findExport(e => e.ABXYButton && e.Inventory);

const Output = ({ text }) => {
    const ref = React.useRef();
    const onGamepadDirection = useGamepadScroll(ref);
    React.useLayoutEffect(() => { ref.current.scrollTop = ref.current.scrollHeight; }, []);
    return React.createElement(
        ScrollPanel,
        { ref, onGamepadDirection, scrollDirection: 'y', focusable: true, style: { maxHeight: '45vh' } },
        React.createElement('pre', { style: { whiteSpace: 'pre-wrap', overflowWrap: 'anywhere' } }, text),
    );
};

const showModal = (title, text) => showModalRaw(
    React.createElement(ConfirmModal, {
        bAlertDialog: true,
        strTitle: title,
        strDescription: React.createElement(Output, { text }),
    }),
    window,
);

const ScriptsPanel = ({ helpPanel }) => {
    const [scripts, setScripts] = React.useState([]);

    const refresh = () => fetch(`${window.QuickAccessScriptsBaseURL}/scripts`)
        .then(res => res.json())
        .then(data => setScripts(data ?? []));
    React.useEffect(() => { refresh(); }, []);

    const run = ({ id, name }) => {
        setScripts(scripts.map(s => s.id === id ? { ...s, running: true } : s));
        fetch(`${window.QuickAccessScriptsBaseURL}/run`, { method: 'POST', body: JSON.stringify({ id, name }) })
            .then(res => res.text())
            .then(output => { if (output.trim()) showModal(name, output); })
            .finally(refresh);
    };

    const section = helpPanel.type();
    const row = section.props.children[0];
    const button = row.props.children;

    return React.createElement(
        section.type,
        null,
        scripts.map(script => React.createElement(
            row.type,
            { key: script.id },
            React.createElement(
                button.type,
                { layout: 'below', bottomSeparator: 'none', disabled: script.running, onClick: () => run(script) },
                script.name,
            ),
        )),
    );
};

const addScriptsTab = tabs => {
    const help = tabs.find(tab => tab.panel?.type?.toString().includes('#QuickAccess_Tab_Help_HelpSite'));
    if (!help || tabs.some(tab => tab.key === 'Scripts'))
        return;
    const { className } = help.title.type(help.title.props).props;
    tabs.push({
        key: 'Scripts',
        title: React.createElement('div', { className }, 'Scripts'),
        tab: Icons.Inventory(),
        panel: React.createElement(ScriptsPanel, { helpPanel: help.panel }),
    });
};

for (const name of ['jsx', 'jsxs']) {
    const original = jsxRuntime[name];
    jsxRuntime[name] = (type, props, key) => {
        if (Array.isArray(props.tabs)) addScriptsTab(props.tabs);
        return original(type, props, key);
    };
}

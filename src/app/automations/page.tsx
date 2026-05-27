"use client";

import React, { useState } from "react";

export default function Automations() {
  const [ecoMode, setEcoMode] = useState(true);
  const [sprinklerFlow, setSprinklerFlow] = useState(true);
  const [evScheduled, setEvScheduled] = useState(true);

  // Modal or form simulation state
  const [showNewFlowModal, setShowNewFlowModal] = useState(false);
  const [flowName, setFlowName] = useState("");
  const [flowDescription, setFlowDescription] = useState("");
  const [activeFlowsCount, setActiveFlowsCount] = useState(7);
  const [customFlows, setCustomFlows] = useState<Array<{ name: string; desc: string; active: boolean }>>([]);

  // Calculate dynamic stats
  const activeCount = [ecoMode, sprinklerFlow, evScheduled].filter(Boolean).length + customFlows.filter(f => f.active).length;

  const baseSavings = 0.50;
  const ecoSavings = ecoMode ? 1.50 : 0;
  const sprinklerSavings = sprinklerFlow ? 0.70 : 0;
  const evSavings = evScheduled ? 2.00 : 0;
  const customSavings = customFlows.filter(f => f.active).length * 0.50;
  const totalSavings = (baseSavings + ecoSavings + sprinklerSavings + evSavings + customSavings).toFixed(2);

  const baseOffset = 2.0;
  const ecoOffset = ecoMode ? 4.5 : 0;
  const sprinklerOffset = sprinklerFlow ? 1.2 : 0;
  const evOffset = evScheduled ? 4.7 : 0;
  const customOffset = customFlows.filter(f => f.active).length * 1.0;
  const totalOffset = (baseOffset + ecoOffset + sprinklerOffset + evOffset + customOffset).toFixed(1);

  const efficiencyScore = 70 + (ecoMode ? 10 : 0) + (sprinklerFlow ? 5 : 0) + (evScheduled ? 9 : 0) + (customFlows.filter(f => f.active).length * 2);

  const handleCreateFlow = (e: React.FormEvent) => {
    e.preventDefault();
    if (!flowName.trim()) return;
    setCustomFlows([...customFlows, { name: flowName, desc: flowDescription || "Custom user optimization rule", active: true }]);
    setActiveFlowsCount(prev => prev + 1);
    setFlowName("");
    setFlowDescription("");
    setShowNewFlowModal(false);
  };

  return (
    <main className="max-w-5xl mx-auto px-6 py-8 pb-12">
      {/* Editorial Header Section */}
      <section className="mb-12">
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-6">
          <div className="max-w-xl">
            <span className="inline-block px-3 py-1 rounded-full bg-primary-fixed text-on-primary-fixed font-label text-xs font-bold mb-4 animate-pulse">
              OPTIMIZED
            </span>
            <h2 className="font-headline text-5xl md:text-6xl font-medium tracking-tighter leading-none mb-6">
              Automations
            </h2>
            <p className="text-on-surface-variant text-lg leading-relaxed font-light">
              The Luminous Engine is currently managing{" "}
              <span className="font-bold text-primary italic transition-all">{activeCount + 4} active flows</span> to reduce your carbon footprint while maximizing grid efficiency.
            </p>
          </div>
          <div className="flex gap-2">
            <button className="px-6 py-3 bg-surface-container-highest rounded-lg font-medium flex items-center gap-2 transition-all hover:bg-surface-container-high cursor-pointer">
              <span className="material-symbols-outlined text-sm">filter_list</span>
              <span>Filter</span>
            </button>
            <button
              onClick={() => setShowNewFlowModal(true)}
              className="px-6 py-3 bg-primary text-on-primary rounded-lg font-medium flex items-center gap-2 transition-all hover:shadow-lg hover:shadow-primary-container/20 cursor-pointer active:scale-95"
            >
              <span className="material-symbols-outlined text-sm animate-spin-slow">add</span>
              <span>New Flow</span>
            </button>
          </div>
        </div>
      </section>

      {/* Asymmetric Bento Grid for Automations */}
      <div className="grid grid-cols-1 md:grid-cols-12 gap-8">
        {/* Featured Card: Peak Hours Eco Mode */}
        <div className="md:col-span-8 bg-surface-container-lowest rounded-xl p-8 editorial-shadow flex flex-col justify-between min-h-[320px] relative overflow-hidden group border border-outline-variant/5">
          <div className="absolute top-0 right-0 w-64 h-64 bg-primary-container/10 rounded-full blur-3xl -mr-20 -mt-20 group-hover:bg-primary-container/20 transition-all duration-700"></div>
          <div className="relative z-10 flex justify-between items-start">
            <div className="flex flex-col gap-1">
              <div className={`w-12 h-12 rounded-lg flex items-center justify-center mb-4 transition-colors ${ecoMode ? "bg-primary/10 text-primary" : "bg-surface-container text-outline"}`}>
                <span className="material-symbols-outlined" style={{ fontVariationSettings: "'FILL' 1" }}>
                  eco
                </span>
              </div>
              <h3 className="font-headline text-3xl font-bold tracking-tight">Peak Hours Eco Mode</h3>
              <p className="text-on-surface-variant text-lg mt-2 max-w-md">
                Automatically dims lights and adjusts HVAC when energy demand is highest.
              </p>
            </div>
            {/* Toggle Switch */}
            <label className="relative inline-flex items-center cursor-pointer">
              <input
                type="checkbox"
                checked={ecoMode}
                onChange={(e) => setEcoMode(e.target.checked)}
                className="sr-only peer"
              />
              <div className="w-14 h-8 bg-surface-container-high peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-6 rtl:peer-checked:after:-translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[4px] after:start-[4px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:bg-primary"></div>
            </label>
          </div>
          <div className="relative z-10 mt-8 flex items-center gap-6">
            <div className="flex -space-x-2">
              <div className="w-8 h-8 rounded-full bg-surface-container-highest border-2 border-surface-container-lowest flex items-center justify-center">
                <span className="material-symbols-outlined text-xs">lightbulb</span>
              </div>
              <div className="w-8 h-8 rounded-full bg-surface-container-highest border-2 border-surface-container-lowest flex items-center justify-center">
                <span className="material-symbols-outlined text-xs">thermostat</span>
              </div>
            </div>
            <span className="text-sm font-label text-on-surface-variant">Influences 12 devices</span>
            <div className={`ml-auto flex items-center gap-2 font-bold font-headline text-xl transition-all ${ecoMode ? "text-primary scale-105" : "text-outline"}`}>
              <span className="material-symbols-outlined text-sm">bolt</span>
              <span>{ecoMode ? "-15%" : "0%"} kWh</span>
            </div>
          </div>
        </div>

        {/* Side Card: Smart Sprinkler */}
        <div className="md:col-span-4 bg-surface-container rounded-xl p-8 flex flex-col justify-between min-h-[320px] relative overflow-hidden group border border-outline-variant/5">
          <div className="absolute bottom-0 right-0 w-32 h-32 bg-secondary/10 rounded-full blur-2xl -mb-10 -mr-10"></div>
          <div className="flex justify-between items-start">
            <div className={`w-12 h-12 rounded-lg flex items-center justify-center transition-colors ${sprinklerFlow ? "bg-secondary/10 text-secondary" : "bg-surface-container-highest text-outline"}`}>
              <span className="material-symbols-outlined" style={{ fontVariationSettings: "'FILL' 1" }}>
                water_drop
              </span>
            </div>
            <label className="relative inline-flex items-center cursor-pointer">
              <input
                type="checkbox"
                checked={sprinklerFlow}
                onChange={(e) => setSprinklerFlow(e.target.checked)}
                className="sr-only peer"
              />
              <div className="w-14 h-8 bg-surface-container-highest peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-6 rtl:peer-checked:after:-translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[4px] after:start-[4px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:bg-secondary"></div>
            </label>
          </div>
          <div>
            <h3 className="font-headline text-2xl font-bold tracking-tight mb-2">Smart Sprinkler</h3>
            <p className="text-on-surface-variant text-sm leading-relaxed">
              Based on local rain forecast. Skips cycles when precipitation is predicted.
            </p>
          </div>
          <div className="pt-6 mt-6 border-t border-outline-variant/20 flex items-center justify-between">
            <div className="flex items-center gap-2">
              <span className="material-symbols-outlined text-secondary text-sm">cloud</span>
              <span className="text-xs font-medium">{sprinklerFlow ? "80%" : "0%"} Rain Chance</span>
            </div>
            <span className={`text-xs font-bold uppercase tracking-widest ${sprinklerFlow ? "text-secondary animate-pulse" : "text-outline"}`}>
              {sprinklerFlow ? "Idle (Forecast Save)" : "Inactive"}
            </span>
          </div>
        </div>

        {/* Render Custom Added Flows */}
        {customFlows.map((flow, index) => (
          <div
            key={index}
            className="md:col-span-6 bg-surface-container-low rounded-xl p-8 flex flex-col justify-between min-h-[220px] relative overflow-hidden border border-outline-variant/10 transition-all hover:bg-surface-container-high"
          >
            <div className="flex justify-between items-start">
              <div>
                <h3 className="font-headline text-2xl font-bold tracking-tight mb-2">{flow.name}</h3>
                <p className="text-on-surface-variant text-sm leading-relaxed max-w-sm">{flow.desc}</p>
              </div>
              <label className="relative inline-flex items-center cursor-pointer">
                <input
                  type="checkbox"
                  checked={flow.active}
                  onChange={(e) => {
                    const updated = [...customFlows];
                    updated[index].active = e.target.checked;
                    setCustomFlows(updated);
                  }}
                  className="sr-only peer"
                />
                <div className="w-14 h-8 bg-surface-container-high peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-6 rtl:peer-checked:after:-translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[4px] after:start-[4px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:bg-primary"></div>
              </label>
            </div>
            <div className="pt-4 mt-4 border-t border-outline-variant/10 flex justify-between items-center text-xs font-label text-outline">
              <span>Rule Activated</span>
              <span className={flow.active ? "text-primary font-semibold" : "text-outline"}>
                {flow.active ? "Running" : "Paused"}
              </span>
            </div>
          </div>
        ))}

        {/* Full Width Content / Stats */}
        <div className="md:col-span-12 py-10">
          <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
            <div className="p-6 bg-surface-container-low rounded-lg transition-all hover:bg-surface-container-high">
              <p className="font-label text-xs uppercase tracking-widest text-on-surface-variant mb-2">Daily Savings</p>
              <p className="font-headline text-3xl font-medium transition-all">${totalSavings}</p>
            </div>
            <div className="p-6 bg-surface-container-low rounded-lg transition-all hover:bg-surface-container-high">
              <p className="font-label text-xs uppercase tracking-widest text-on-surface-variant mb-2">Carbon Offset</p>
              <p className="font-headline text-3xl font-medium transition-all">{totalOffset}kg</p>
            </div>
            <div className="p-6 bg-surface-container-low rounded-lg transition-all hover:bg-surface-container-high">
              <p className="font-label text-xs uppercase tracking-widest text-on-surface-variant mb-2">Efficiency Score</p>
              <p className="font-headline text-3xl font-medium text-primary transition-all">{efficiencyScore}/100</p>
            </div>
            <div className="p-6 bg-surface-container-low rounded-lg transition-all hover:bg-surface-container-high">
              <p className="font-label text-xs uppercase tracking-widest text-on-surface-variant mb-2">Grid Health</p>
              <p className="font-headline text-3xl font-medium text-on-surface">Stable</p>
            </div>
          </div>
        </div>

        {/* EV Card: Bottom Wide */}
        <div className="md:col-span-12 bg-inverse-surface rounded-xl p-8 editorial-shadow relative overflow-hidden group">
          <div
            className="absolute inset-0 opacity-10 group-hover:scale-105 transition-transform duration-1000"
            style={{
              backgroundImage: "url('https://images.unsplash.com/photo-1563720223185-11003d516935?q=80&w=800')",
              backgroundSize: "cover",
              backgroundPosition: "center"
            }}
          ></div>
          <div className="relative z-10 flex flex-col md:flex-row gap-8 items-center justify-between">
            <div className="flex items-center gap-6">
              <div className={`w-16 h-16 rounded-full flex items-center justify-center shrink-0 transition-colors ${evScheduled ? "bg-primary text-on-primary" : "bg-surface-container-highest text-outline"}`}>
                <span className="material-symbols-outlined text-3xl">ev_station</span>
              </div>
              <div>
                <h3 className="font-headline text-3xl font-bold text-inverse-on-surface tracking-tight">EV Scheduled Charging</h3>
                <p className="text-surface-variant text-lg max-w-md mt-1 font-light">
                  Charges during lowest tariff rates between 12:00 AM and 5:00 AM.
                </p>
              </div>
            </div>
            <div className="flex items-center gap-12 w-full md:w-auto">
              <div className="hidden lg:block text-right">
                <p className="text-surface-variant text-xs uppercase tracking-widest mb-1">Next Active Cycle</p>
                <p className="text-inverse-on-surface font-headline text-xl">
                  {evScheduled ? "Today, 11:45 PM" : "Deactivated"}
                </p>
              </div>
              <div className="flex-grow md:flex-grow-0">
                <label className="relative inline-flex items-center cursor-pointer scale-125">
                  <input
                    type="checkbox"
                    checked={evScheduled}
                    onChange={(e) => setEvScheduled(e.target.checked)}
                    className="sr-only peer"
                  />
                  <div className="w-14 h-8 bg-surface-variant/20 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-6 rtl:peer-checked:after:-translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[4px] after:start-[4px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:bg-primary-container"></div>
                </label>
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Footer Visual Section */}
      <section className="mt-20 flex flex-col items-center select-none">
        <div className="w-full h-px bg-gradient-to-r from-transparent via-outline-variant/30 to-transparent mb-8"></div>
        <p className="font-label text-sm text-on-surface-variant flex items-center gap-2">
          <span className="material-symbols-outlined text-primary text-base">verified</span>
          System algorithms are optimized for Northern European Grid Standards
        </p>
      </section>

      {/* New Flow Modal Simulation */}
      {showNewFlowModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-on-background/40 backdrop-blur-sm p-4">
          <div className="bg-surface-container-lowest rounded-xl p-8 max-w-md w-full border border-outline-variant/20 shadow-2xl animate-in fade-in zoom-in-95 duration-200">
            <div className="flex justify-between items-center mb-6">
              <h3 className="font-headline font-bold text-2xl text-on-surface">Create New Flow</h3>
              <button
                onClick={() => setShowNewFlowModal(false)}
                className="w-8 h-8 rounded-full hover:bg-surface-container flex items-center justify-center cursor-pointer transition-colors"
              >
                <span className="material-symbols-outlined text-sm">close</span>
              </button>
            </div>
            <form onSubmit={handleCreateFlow} className="space-y-6">
              <div className="space-y-2">
                <label className="text-xs font-bold uppercase tracking-wider text-outline">Flow Name</label>
                <input
                  type="text"
                  required
                  placeholder="e.g. Smart Water Recycling"
                  value={flowName}
                  onChange={(e) => setFlowName(e.target.value)}
                  className="w-full bg-surface-container-low border border-outline-variant/30 rounded-lg px-4 py-3 text-sm focus:outline-none focus:border-primary focus:bg-surface-container-lowest transition-all"
                />
              </div>
              <div className="space-y-2">
                <label className="text-xs font-bold uppercase tracking-wider text-outline">Description</label>
                <textarea
                  placeholder="e.g. Delays washer until storage tanks exceed 50% capacity."
                  value={flowDescription}
                  onChange={(e) => setFlowDescription(e.target.value)}
                  rows={3}
                  className="w-full bg-surface-container-low border border-outline-variant/30 rounded-lg px-4 py-3 text-sm focus:outline-none focus:border-primary focus:bg-surface-container-lowest transition-all resize-none"
                />
              </div>
              <div className="flex gap-3 justify-end pt-4">
                <button
                  type="button"
                  onClick={() => setShowNewFlowModal(false)}
                  className="px-5 py-2.5 bg-surface-container hover:bg-surface-container-high rounded-lg text-sm font-medium cursor-pointer transition-all"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  className="px-5 py-2.5 bg-primary text-on-primary hover:opacity-90 rounded-lg text-sm font-medium cursor-pointer transition-all active:scale-95"
                >
                  Create Flow
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </main>
  );
}

"use client";

import React, { useState } from "react";

export default function Dashboard() {
  // Device active states
  const [hvacActive, setHvacActive] = useState(true);
  const [evActive, setEvActive] = useState(true);
  const [sprinklerActive, setSprinklerActive] = useState(false);

  // Schedules and alerts
  const [isScheduled, setIsScheduled] = useState(false);
  const [showNotification, setShowNotification] = useState(false);

  // Dynamic calculations based on state
  const hvacDraw = hvacActive ? 1.2 : 0;
  const evDraw = evActive ? 7.4 : 0;
  const sprinklerDraw = sprinklerActive ? 18 : 0; // 18 L/m when active

  const totalPower = (hvacDraw + evDraw).toFixed(1);
  const waterFlow = sprinklerActive ? "18 L/m" : "0 L/m";
  const waterToday = sprinklerActive ? 258 : 240;

  return (
    <main className="max-w-5xl mx-auto px-6 pt-8 space-y-12 pb-12">
      {/* Centerpiece: Luminous Engine Dial */}
      <section className="flex flex-col items-center">
        <div className="relative w-72 h-72 md:w-80 md:h-80 flex items-center justify-center">
          {/* Shadow Glow */}
          <div className="absolute inset-0 rounded-full bg-primary/5 blur-3xl"></div>
          
          {/* Outer Ring: Energy (primary) */}
          <svg className="absolute w-full h-full -rotate-90 transform" viewBox="0 0 100 100">
            <circle
              className="text-surface-container"
              cx="50"
              cy="50"
              fill="transparent"
              r="45"
              stroke="currentColor"
              strokeWidth="6"
            ></circle>
            <circle
              className="text-primary-container transition-all duration-1000 ease-out"
              cx="50"
              cy="50"
              fill="transparent"
              r="45"
              stroke="currentColor"
              strokeDasharray="282.7"
              strokeDashoffset={hvacActive && evActive ? "70" : hvacActive ? "180" : evActive ? "100" : "282.7"}
              strokeLinecap="round"
              strokeWidth="6"
            ></circle>
          </svg>
          
          {/* Inner Ring: Water (secondary) */}
          <svg className="absolute w-3/4 h-3/4 -rotate-90 transform" viewBox="0 0 100 100">
            <circle
              className="text-surface-container-high"
              cx="50"
              cy="50"
              fill="transparent"
              r="45"
              stroke="currentColor"
              strokeWidth="8"
            ></circle>
            <circle
              className="text-secondary transition-all duration-1000 ease-out"
              cx="50"
              cy="50"
              fill="transparent"
              r="45"
              stroke="currentColor"
              strokeDasharray="282.7"
              strokeDashoffset={sprinklerActive ? "60" : "120"}
              strokeLinecap="round"
              strokeWidth="8"
            ></circle>
          </svg>
          
          {/* Central Content */}
          <div className="z-10 text-center select-none">
            <div className="font-headline text-5xl md:text-6xl font-bold text-on-surface transition-all">
              {totalPower}
            </div>
            <div className="text-label-md font-medium text-outline uppercase tracking-widest mt-1">
              kW Live Draw
            </div>
            <div className="mt-4 flex items-center justify-center gap-2 text-secondary font-semibold transition-all">
              <span className="material-symbols-outlined text-sm animate-bounce">water_drop</span>
              <span className="font-headline text-xl">{waterToday}L Today</span>
            </div>
          </div>
        </div>

        {/* Stats Metadata Asymmetry */}
        <div className="grid grid-cols-2 gap-8 mt-10 w-full max-w-md">
          <div className="space-y-1">
            <span className="text-xs font-bold uppercase tracking-tighter text-outline">Energy Efficiency</span>
            <div className="flex items-baseline gap-1">
              <span className="font-headline text-2xl font-bold text-primary">88%</span>
              <span className="material-symbols-outlined text-primary text-sm animate-pulse">trending_up</span>
            </div>
          </div>
          <div className="space-y-1 text-right">
            <span className="text-xs font-bold uppercase tracking-tighter text-outline">Resource Health</span>
            <div className="flex items-baseline justify-end gap-1">
              <span className="font-headline text-2xl font-bold text-on-surface">
                {hvacActive && evActive ? "Optimal" : "Conserving"}
              </span>
            </div>
          </div>
        </div>
      </section>

      {/* Active Appliances Section */}
      <section className="space-y-6">
        <div className="flex items-end justify-between px-2">
          <div>
            <h2 className="font-headline text-2xl font-bold tracking-tight text-on-surface">Active Appliances</h2>
            <p className="text-body-sm text-outline">
              {[hvacActive, evActive, sprinklerActive].filter(Boolean).length} systems drawing resources
            </p>
          </div>
          <button
            onClick={() => {
              setHvacActive(true);
              setEvActive(true);
              setSprinklerActive(true);
            }}
            className="text-primary font-semibold text-sm hover:underline cursor-pointer"
          >
            Activate All
          </button>
        </div>

        {/* Horizontal Scroll Cards */}
        <div className="flex gap-6 overflow-x-auto no-scrollbar pb-6 snap-x">
          {/* HVAC Card */}
          <div className="snap-start flex-shrink-0 w-64 p-6 rounded-xl bg-surface-container-low shadow-sm transition-all hover:bg-surface-container-high">
            <div className="flex justify-between items-start mb-8">
              <div className={`p-3 rounded-lg transition-colors ${hvacActive ? "bg-primary-container/20 text-primary" : "bg-surface-container-highest text-outline"}`}>
                <span className={`material-symbols-outlined ${hvacActive ? "animate-spin" : ""}`} style={{ animationDuration: "8s" }}>ac_unit</span>
              </div>
              <label className="relative inline-flex items-center cursor-pointer">
                <input
                  type="checkbox"
                  checked={hvacActive}
                  onChange={(e) => setHvacActive(e.target.checked)}
                  className="sr-only peer"
                />
                <div className="w-11 h-6 bg-surface-container-highest rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-0.5 after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-primary"></div>
              </label>
            </div>
            <h3 className="font-headline text-lg font-bold text-on-surface">HVAC</h3>
            <div className="mt-2 space-y-1">
              <div className="flex justify-between text-sm">
                <span className="text-outline">Current Draw</span>
                <span className="font-headline font-bold text-on-surface">{hvacDraw} kW</span>
              </div>
              <div className="w-full bg-surface-container-highest h-1.5 rounded-full overflow-hidden">
                <div
                  className="bg-primary h-full transition-all duration-500"
                  style={{ width: hvacActive ? "66%" : "0%" }}
                ></div>
              </div>
            </div>
          </div>

          {/* EV Charger Card */}
          <div className="snap-start flex-shrink-0 w-64 p-6 rounded-xl bg-surface-container-low shadow-sm transition-all hover:bg-surface-container-high">
            <div className="flex justify-between items-start mb-8">
              <div className={`p-3 rounded-lg transition-colors ${evActive ? "bg-primary-container/20 text-primary" : "bg-surface-container-highest text-outline"}`}>
                <span className="material-symbols-outlined">ev_station</span>
              </div>
              <label className="relative inline-flex items-center cursor-pointer">
                <input
                  type="checkbox"
                  checked={evActive}
                  onChange={(e) => setEvActive(e.target.checked)}
                  className="sr-only peer"
                />
                <div className="w-11 h-6 bg-surface-container-highest rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-0.5 after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-primary"></div>
              </label>
            </div>
            <h3 className="font-headline text-lg font-bold text-on-surface">EV Charger</h3>
            <div className="mt-2 space-y-1">
              <div className="flex justify-between text-sm">
                <span className="text-outline">Current Draw</span>
                <span className="font-headline font-bold text-on-surface">{evDraw} kW</span>
              </div>
              <div className="w-full bg-surface-container-highest h-1.5 rounded-full overflow-hidden">
                <div
                  className="bg-primary h-full transition-all duration-500"
                  style={{ width: evActive ? "85%" : "0%" }}
                ></div>
              </div>
            </div>
          </div>

          {/* Smart Sprinkler Card */}
          <div className="snap-start flex-shrink-0 w-64 p-6 rounded-xl bg-surface-container-low shadow-sm transition-all hover:bg-surface-container-high">
            <div className="flex justify-between items-start mb-8">
              <div className={`p-3 rounded-lg transition-colors ${sprinklerActive ? "bg-secondary-container/20 text-secondary" : "bg-surface-container-highest text-outline"}`}>
                <span className="material-symbols-outlined">sprinkler</span>
              </div>
              <label className="relative inline-flex items-center cursor-pointer">
                <input
                  type="checkbox"
                  checked={sprinklerActive}
                  onChange={(e) => setSprinklerActive(e.target.checked)}
                  className="sr-only peer"
                />
                <div className="w-11 h-6 bg-surface-container-highest rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-0.5 after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-secondary"></div>
              </label>
            </div>
            <h3 className="font-headline text-lg font-bold text-on-surface">Smart Sprinkler</h3>
            <div className="mt-2 space-y-1">
              <div className="flex justify-between text-sm">
                <span className="text-outline">Water Flow</span>
                <span className="font-headline font-bold text-on-surface">{waterFlow}</span>
              </div>
              <div className="w-full bg-surface-container-highest h-1.5 rounded-full overflow-hidden">
                <div
                  className="bg-secondary h-full transition-all duration-500"
                  style={{ width: sprinklerActive ? "80%" : "0%" }}
                ></div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Bento Grid Insights */}
      <section className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div className="md:col-span-2 p-8 rounded-2xl bg-surface-container-lowest border-outline-variant/10 shadow-sm relative overflow-hidden group">
          <div className="relative z-10">
            <h4 className="font-headline text-xl font-bold text-on-surface">Peak Saving Window</h4>
            <p className="text-body-sm text-outline mt-2 max-w-xs">
              {isScheduled
                ? "Charging scheduled for off-peak hours (11 PM - 5 AM). Dynamic saver active."
                : "Lower rates available between 11 PM and 5 AM. Schedule your EV charge now."}
            </p>
            <button
              onClick={() => {
                setIsScheduled(!isScheduled);
                setShowNotification(true);
                setTimeout(() => setShowNotification(false), 3000);
              }}
              className="mt-6 px-6 py-2.5 bg-primary text-on-primary font-semibold rounded-lg hover:opacity-90 transition-all active:scale-95 cursor-pointer"
            >
              {isScheduled ? "Cancel Schedule" : "Schedule Now"}
            </button>
          </div>
          <div className="absolute right-0 bottom-0 opacity-10 group-hover:scale-110 transition-transform select-none">
            <span className="material-symbols-outlined text-[160px] translate-x-12 translate-y-12">bolt</span>
          </div>
        </div>
        <div className="p-8 rounded-2xl bg-secondary text-on-secondary flex flex-col justify-between relative overflow-hidden group">
          <div className="absolute bottom-0 right-0 w-32 h-32 bg-white/5 rounded-full blur-2xl -mb-10 -mr-10 group-hover:bg-white/10 transition-all duration-500"></div>
          <div>
            <span className="material-symbols-outlined text-3xl">water_drop</span>
            <h4 className="font-headline text-lg font-bold mt-4">Water Leak Alert</h4>
          </div>
          <p className="text-sm opacity-90 mt-2">
            No abnormal flow detected in the main line today.
          </p>
          <div className="mt-6 font-headline text-2xl font-bold">Secure</div>
        </div>
      </section>

      {/* Floating Action Banner Alert */}
      {showNotification && (
        <div className="fixed top-24 left-1/2 transform -translate-x-1/2 z-50 bg-primary text-on-primary px-6 py-3 rounded-full shadow-lg flex items-center gap-2 animate-bounce">
          <span className="material-symbols-outlined text-sm">check_circle</span>
          <span className="text-sm font-semibold">
            {isScheduled ? "EV charging successfully scheduled!" : "EV schedule cancelled."}
          </span>
        </div>
      )}
    </main>
  );
}

"use client";

import React, { useState } from "react";

interface DayData {
  day: string;
  energy: number; // in kWh
  water: number;  // in Liters
}

export default function UsageHistory() {
  const [activeDayIndex, setActiveDayIndex] = useState<number>(3); // Default index for THU
  const [isAutomated, setIsAutomated] = useState(false);
  const [savingsToast, setSavingsToast] = useState(false);

  const weeklyData: DayData[] = [
    { day: "MON", energy: 12.5, water: 380 },
    { day: "TUE", energy: 15.8, water: 410 },
    { day: "WED", energy: 19.4, water: 490 },
    { day: "THU", energy: 22.1, water: 240 }, // Active highlight
    { day: "FRI", energy: 11.2, water: 310 },
    { day: "SAT", energy: 9.8,  water: 290 },
    { day: "SUN", energy: 14.2, water: 350 },
  ];

  const activeData = weeklyData[activeDayIndex];

  return (
    <main className="px-6 py-8 max-w-5xl mx-auto space-y-10 pb-12">
      {/* Hero Section: Dynamic Summary */}
      <section className="grid grid-cols-1 md:grid-cols-12 gap-6">
        <div className="md:col-span-8 p-8 rounded-xl bg-surface-container-low flex flex-col justify-between relative overflow-hidden">
          <div className="relative z-10">
            <span className="font-label text-xs font-semibold tracking-widest text-primary uppercase bg-primary-fixed/30 px-3 py-1 rounded-full">
              Weekly Insight
            </span>
            <h2 className="font-headline text-4xl mt-4 font-bold leading-tight max-w-lg">
              Your efficiency rose by <span className="text-primary font-bold">12%</span> since last Monday.
            </h2>
          </div>
          <div className="mt-8 flex gap-8 relative z-10">
            <div>
              <p className="font-label text-sm text-on-surface-variant">Avg. Daily Energy</p>
              <p className="font-headline text-2xl font-bold text-on-surface">14.2 kWh</p>
            </div>
            <div>
              <p className="font-label text-sm text-on-surface-variant">Avg. Daily Water</p>
              <p className="font-headline text-2xl font-bold text-on-surface">420 L</p>
            </div>
          </div>
          {/* Abstract Gradient Decor */}
          <div className="absolute top-0 right-0 w-64 h-64 bg-gradient-to-br from-primary-container/20 to-transparent rounded-full -mr-20 -mt-20 blur-3xl"></div>
        </div>
        <div className="md:col-span-4 p-8 rounded-xl bg-primary text-on-primary flex flex-col justify-between shadow-xl shadow-primary/10 group transition-all hover:-translate-y-1">
          <div className="flex justify-between items-start">
            <span className="material-symbols-outlined text-4xl" style={{ fontVariationSettings: "'FILL' 1" }}>
              bolt
            </span>
            <span className="material-symbols-outlined opacity-50 group-hover:translate-x-1 group-hover:-translate-y-1 transition-transform">
              arrow_outward
            </span>
          </div>
          <div>
            <p className="font-headline text-4xl font-bold">-$42.00</p>
            <p className="font-label text-sm opacity-80 mt-1">Estimated Savings this month</p>
          </div>
        </div>
      </section>

      {/* Usage Trends: The "Pulse" Chart Area */}
      <section className="space-y-6">
        <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
          <div>
            <h3 className="font-headline text-2xl font-bold">Usage Trends</h3>
            <p className="font-label text-on-surface-variant">7-Day Resource Comparison</p>
          </div>
          <div className="flex items-center gap-6">
            <div className="flex items-center gap-2">
              <div className="w-3 h-3 rounded-full bg-primary animate-pulse"></div>
              <span className="text-xs font-medium">Energy (kWh)</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-3 h-3 rounded-full bg-secondary animate-pulse"></div>
              <span className="text-xs font-medium">Water (L)</span>
            </div>
          </div>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-4 gap-6">
          {/* 7-Day Chart */}
          <div className="lg:col-span-3 p-8 rounded-xl bg-surface-container-lowest border border-outline-variant/10 shadow-sm h-80 flex flex-col justify-between">
            <div className="flex-1 flex items-end gap-2 md:gap-4 px-2 h-60">
              {weeklyData.map((d, index) => {
                const isActive = activeDayIndex === index;
                // Calculate percentage heights based on max values
                const energyHeight = `${(d.energy / 25) * 100}%`;
                const waterHeight = `${(d.water / 600) * 100}%`;

                return (
                  <div
                    key={d.day}
                    onClick={() => setActiveDayIndex(index)}
                    className="flex-1 flex flex-col items-center gap-2 h-full justify-end cursor-pointer group select-none"
                  >
                    <div className="w-full flex justify-center items-end gap-1 h-full relative">
                      {/* Bar 1: Energy */}
                      <div
                        style={{ height: energyHeight }}
                        className={`w-2.5 md:w-5 rounded-t-full transition-all duration-300 ${
                          isActive
                            ? "bg-primary"
                            : "bg-primary/20 group-hover:bg-primary/50"
                        }`}
                      ></div>
                      {/* Bar 2: Water */}
                      <div
                        style={{ height: waterHeight }}
                        className={`w-2.5 md:w-5 rounded-t-full transition-all duration-300 ${
                          isActive
                            ? "bg-secondary"
                            : "bg-secondary/20 group-hover:bg-secondary/50"
                        }`}
                      ></div>
                    </div>
                    <span
                      className={`text-[10px] font-bold transition-colors ${
                        isActive ? "text-on-surface" : "text-on-surface-variant"
                      }`}
                    >
                      {d.day}
                    </span>
                  </div>
                );
              })}
            </div>
          </div>

          {/* Interactive Tooltip Card for Active Day */}
          <div className="p-6 rounded-xl bg-surface-container border border-outline-variant/10 flex flex-col justify-between">
            <div>
              <h4 className="font-headline font-bold text-lg text-on-surface">
                {activeData.day} Details
              </h4>
              <p className="text-xs text-outline mt-1">Resource Consumption Profile</p>
            </div>
            
            <div className="space-y-4 my-4">
              <div className="flex justify-between items-center bg-surface-container-lowest p-3 rounded-lg border border-outline-variant/5">
                <div className="flex items-center gap-2">
                  <span className="material-symbols-outlined text-primary">bolt</span>
                  <span className="text-sm font-medium">Energy</span>
                </div>
                <span className="font-headline font-bold text-on-surface">
                  {activeData.energy} <span className="text-xs font-normal text-outline">kWh</span>
                </span>
              </div>

              <div className="flex justify-between items-center bg-surface-container-lowest p-3 rounded-lg border border-outline-variant/5">
                <div className="flex items-center gap-2">
                  <span className="material-symbols-outlined text-secondary">water_drop</span>
                  <span className="text-sm font-medium">Water</span>
                </div>
                <span className="font-headline font-bold text-on-surface">
                  {activeData.water} <span className="text-xs font-normal text-outline">L</span>
                </span>
              </div>
            </div>

            <p className="text-[11px] text-outline italic">
              * Click on another day in the chart to inspect its metrics.
            </p>
          </div>
        </div>
      </section>

      {/* Top Consumers: Bento Grid Style */}
      <section className="space-y-6">
        <h3 className="font-headline text-2xl font-bold">Top Consumers</h3>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          {/* Appliance 1 */}
          <div className="bg-surface-container p-6 rounded-xl flex flex-col justify-between hover:bg-surface-container-high transition-all hover:-translate-y-1">
            <div className="flex justify-between items-start">
              <div className="w-12 h-12 rounded-lg bg-surface-container-highest flex items-center justify-center">
                <span className="material-symbols-outlined text-primary">hvac</span>
              </div>
              <span className="text-xs font-bold text-error">+4% vs LW</span>
            </div>
            <div className="mt-8">
              <h4 className="font-headline text-lg font-bold">HVAC System</h4>
              <div className="flex items-center gap-2 mt-2">
                <span className="font-headline text-2xl font-bold">84.2</span>
                <span className="text-sm font-label text-on-surface-variant">kWh</span>
              </div>
              <div className="w-full bg-surface-container-highest h-1 rounded-full mt-4 overflow-hidden">
                <div className="bg-primary h-full w-[75%]"></div>
              </div>
            </div>
          </div>

          {/* Appliance 2 */}
          <div className="bg-surface-container p-6 rounded-xl flex flex-col justify-between hover:bg-surface-container-high transition-all hover:-translate-y-1">
            <div className="flex justify-between items-start">
              <div className="w-12 h-12 rounded-lg bg-surface-container-highest flex items-center justify-center">
                <span className="material-symbols-outlined text-secondary">local_laundry_service</span>
              </div>
              <span className="text-xs font-bold text-primary">-12% vs LW</span>
            </div>
            <div className="mt-8">
              <h4 className="font-headline text-lg font-bold">Dishwasher</h4>
              <div className="flex items-center gap-2 mt-2">
                <span className="font-headline text-2xl font-bold">156</span>
                <span className="text-sm font-label text-on-surface-variant">Liters</span>
              </div>
              <div className="w-full bg-surface-container-highest h-1 rounded-full mt-4 overflow-hidden">
                <div className="bg-secondary h-full w-[45%]"></div>
              </div>
            </div>
          </div>

          {/* Appliance 3 */}
          <div className="bg-surface-container p-6 rounded-xl flex flex-col justify-between hover:bg-surface-container-high transition-all hover:-translate-y-1">
            <div className="flex justify-between items-start">
              <div className="w-12 h-12 rounded-lg bg-surface-container-highest flex items-center justify-center">
                <span className="material-symbols-outlined text-primary">ev_station</span>
              </div>
              <span className="text-xs font-bold text-on-surface-variant">Stable</span>
            </div>
            <div className="mt-8">
              <h4 className="font-headline text-lg font-bold">EV Charger</h4>
              <div className="flex items-center gap-2 mt-2">
                <span className="font-headline text-2xl font-bold">52.0</span>
                <span className="text-sm font-label text-on-surface-variant">kWh</span>
              </div>
              <div className="w-full bg-surface-container-highest h-1 rounded-full mt-4 overflow-hidden">
                <div className="bg-primary h-full w-[60%]"></div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Anomaly Detection / Advice Section */}
      <section className="bg-secondary-fixed text-on-secondary-fixed p-6 rounded-xl flex flex-col md:flex-row gap-6 items-center transition-all hover:bg-secondary-fixed/95">
        <div className="flex-shrink-0 w-16 h-16 bg-on-secondary-fixed/10 rounded-full flex items-center justify-center select-none">
          <span className="material-symbols-outlined text-3xl animate-bounce" style={{ fontVariationSettings: "'FILL' 1" }}>
            lightbulb
          </span>
        </div>
        <div className="flex-1">
          <h4 className="font-headline text-xl font-bold">Smart Optimization Tip</h4>
          <p className="mt-1 opacity-80 text-sm">
            {isAutomated
              ? "Optimization applied! Your dishwasher scheduling has been successfully set to run off-peak at 11:00 PM."
              : "Your hot water usage peaks between 7 AM and 8 AM. Shifting your dishwasher cycle to 11 PM could save you $14.50/month on off-peak rates."}
          </p>
        </div>
        <button
          onClick={() => {
            setIsAutomated(!isAutomated);
            if (!isAutomated) {
              setSavingsToast(true);
              setTimeout(() => setSavingsToast(false), 3000);
            }
          }}
          className="bg-on-secondary-fixed text-secondary-fixed px-6 py-3 rounded-lg font-bold whitespace-nowrap hover:opacity-90 active:scale-95 transition-all cursor-pointer"
        >
          {isAutomated ? "Undo Schedule" : "Automate Now"}
        </button>
      </section>

      {/* Floating Action Banner Alert */}
      {savingsToast && (
        <div className="fixed top-24 left-1/2 transform -translate-x-1/2 z-50 bg-secondary text-on-secondary px-6 py-3 rounded-full shadow-lg flex items-center gap-2 animate-bounce">
          <span className="material-symbols-outlined text-sm">savings</span>
          <span className="text-sm font-semibold">
            Automation saved! Shifting dishwasher off-peak.
          </span>
        </div>
      )}
    </main>
  );
}

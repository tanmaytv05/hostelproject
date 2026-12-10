import React, { useState } from 'react';
import { HiMenu } from 'react-icons/hi';
import Sidebar from './Sidebar';

const Layout = ({ children }) => {
  const user = JSON.parse(localStorage.getItem('user') || '{}');
  const [sidebarOpen, setSidebarOpen] = useState(true);

  return (
    <div
      className="h-screen overflow-hidden flex flex-col bg-slate-50 text-slate-900"
      style={{
        backgroundImage:
          'radial-gradient(ellipse 75% 45% at 10% 0%, rgba(79, 70, 229, 0.06), transparent 60%), radial-gradient(ellipse 65% 45% at 95% 100%, rgba(14, 165, 233, 0.06), transparent 60%)',
      }}
    >
      {/* Always-visible Top Header */}
      <header className="sticky top-0 z-40 h-16 bg-white/95 backdrop-blur-md border-b border-slate-200/80 px-5 flex items-center justify-between">
        <div className="flex items-center gap-3.5">
          <button
            type="button"
            onClick={() => setSidebarOpen((prev) => !prev)}
            aria-label="Toggle navigation"
            className="p-2 rounded-xl text-slate-600 hover:text-slate-900 hover:bg-slate-100 transition-colors"
          >
            <HiMenu className="w-6 h-6" />
          </button>

          <div className="flex items-center gap-3">
            <div className="w-9 h-9 rounded-xl bg-indigo-600 text-white flex items-center justify-center font-extrabold text-lg shadow-sm shadow-indigo-600/30">
              H
            </div>
            <div>
              <h1 className="text-lg font-extrabold text-slate-900 tracking-tight leading-none">
                HostelHub
              </h1>
              <p className="text-[10px] uppercase tracking-[0.18em] text-slate-400 font-bold mt-1">
                Smart Management
              </p>
            </div>
          </div>
        </div>

        <div className="flex items-center gap-3">
          <span className="text-xs font-semibold uppercase tracking-wider px-3 py-1 rounded-full bg-indigo-50 text-indigo-700 border border-indigo-100">
            {user?.role || 'user'}
          </span>
          <span className="text-sm font-medium text-slate-600 hidden sm:inline">
            {user?.name}
          </span>
        </div>
      </header>

      <div className="flex flex-1 min-w-0 min-h-0 overflow-hidden relative">
        {/* Mobile backdrop when sidebar is open */}
        {sidebarOpen && (
          <div
            className="fixed inset-0 top-16 bg-slate-900/30 backdrop-blur-xs z-30 lg:hidden"
            onClick={() => setSidebarOpen(false)}
          />
        )}

        <Sidebar isOpen={sidebarOpen} onClose={() => setSidebarOpen(false)} />

        <main className="flex-1 overflow-y-auto overscroll-contain min-w-0">
          {children}
        </main>
      </div>
    </div>
  );
};

export default Layout;

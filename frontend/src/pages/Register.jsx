import React from 'react';
import { Link } from 'react-router-dom';
import { HiShieldExclamation } from 'react-icons/hi';

const Register = () => {
  return (
    <div
      className="min-h-screen flex items-center justify-center p-4 bg-slate-50"
      style={{
        backgroundImage:
          'radial-gradient(circle at 15% 15%, rgba(99, 102, 241, 0.08), transparent 45%), radial-gradient(circle at 85% 85%, rgba(14, 165, 233, 0.08), transparent 45%)',
      }}
    >
      <div className="max-w-md w-full bg-white/95 backdrop-blur-md border border-slate-200/80 rounded-2xl p-8 shadow-xl shadow-slate-200/60 text-center">
        <div className="flex justify-center mb-6">
          <div className="p-4 bg-rose-50 rounded-2xl border border-rose-200 text-rose-500">
            <HiShieldExclamation className="h-11 w-11" />
          </div>
        </div>

        <h2 className="text-2xl font-bold text-slate-900 mb-3 tracking-tight">
          Registration Restricted
        </h2>

        <p className="text-slate-600 text-sm leading-relaxed mb-8">
          Self-registration is currently disabled. Student accounts can only be created directly by a{' '}
          <span className="text-indigo-600 font-semibold">Hostel Warden</span> or{' '}
          <span className="text-indigo-600 font-semibold">Administrator</span>.
        </p>

        <Link
          to="/login"
          className="block w-full bg-indigo-600 hover:bg-indigo-700 text-white font-semibold py-3.5 rounded-xl shadow-md shadow-indigo-600/20 transition-all active:scale-[0.99]"
        >
          Return to Login
        </Link>
      </div>
    </div>
  );
};

export default Register;

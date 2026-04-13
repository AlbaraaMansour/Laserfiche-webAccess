var Mr = Object.defineProperty;
var Ir = (e, r, t) => r in e ? Mr(e, r, { enumerable: !0, configurable: !0, writable: !0, value: t }) : e[r] = t;
var f = (e, r, t) => Ir(e, typeof r != "symbol" ? r + "" : r, t);
var X = /* @__PURE__ */ ((e) => (e.Operator = "operator", e.Operand = "value", e.Array = "array", e.FieldById = "fieldById", e.Factor = "factor", e))(X || {});
class je {
  constructor(r, t) {
    f(this, "parent");
    f(this, "type");
    f(this, "term");
    f(this, "children");
    var n;
    this.type = r.type, this.term = r.term, this.parent = t, this.children = (n = r.children) == null ? void 0 : n.map((s) => new je(s, this));
  }
  getParent() {
    return this.parent;
  }
}
var ne = /* @__PURE__ */ ((e) => (e[e.All = 0] = "All", e[e.CurrentRow = 1] = "CurrentRow", e[e.SpecificIdx = 2] = "SpecificIdx", e))(ne || {}), M = /* @__PURE__ */ ((e) => (e[e.Unknown = 0] = "Unknown", e[e.InvalidParameters = 1] = "InvalidParameters", e[e.DivByZero = 2] = "DivByZero", e[e.EmptyField = 3] = "EmptyField", e[e.InvalidExpression = 4] = "InvalidExpression", e[e.Cycle = 5] = "Cycle", e[e.InvalidField = 6] = "InvalidField", e[e.HasToken = 7] = "HasToken", e[e.ValueCannotBeResolved = 8] = "ValueCannotBeResolved", e[e.TokenCannotBeResolved = 9] = "TokenCannotBeResolved", e[e.TableValueCannotBeResolved = 10] = "TableValueCannotBeResolved", e[e.TypeNotMatch = 11] = "TypeNotMatch", e[e.CannotCastType = 12] = "CannotCastType", e[e.InvalidCriterion = 13] = "InvalidCriterion", e))(M || {}), Oe = /* @__PURE__ */ ((e) => (e[e.string = 0] = "string", e[e.number = 1] = "number", e[e.date = 2] = "date", e[e.time = 3] = "time", e[e.checkbox = 4] = "checkbox", e))(Oe || {}), w = /* @__PURE__ */ ((e) => (e[e.None = 0] = "None", e[e.Any = 1] = "Any", e[e.String = 2] = "String", e[e.Number = 3] = "Number", e[e.Date = 4] = "Date", e[e.Bool = 5] = "Bool", e[e.Array = 6] = "Array", e))(w || {});
class G extends Error {
  constructor(t) {
    super();
    f(this, "args", []);
    f(this, "type");
    this.type = t;
  }
}
class le extends G {
  constructor() {
    super(
      1
      /* InvalidParameters */
    );
  }
}
class ge extends G {
  constructor() {
    super(
      7
      /* HasToken */
    );
  }
}
class De extends G {
  constructor() {
    super(
      8
      /* ValueCannotBeResolved */
    );
  }
}
class Jo extends G {
  constructor() {
    super(
      2
      /* DivByZero */
    );
  }
}
class Ve extends G {
  constructor() {
    super(
      9
      /* TokenCannotBeResolved */
    );
  }
}
class Ce extends G {
  constructor() {
    super(
      10
      /* TableValueCannotBeResolved */
    );
  }
}
class be extends G {
  constructor(r, t) {
    super(
      12
      /* CannotCastType */
    ), this.args.push([r, t]);
  }
}
class Dr extends G {
  constructor(r) {
    super(
      13
      /* InvalidCriterion */
    ), this.args.push(r);
  }
}
/*!
 *  decimal.js v10.5.0
 *  An arbitrary-precision Decimal type for JavaScript.
 *  https://github.com/MikeMcl/decimal.js
 *  Copyright (c) 2025 Michael Mclaughlin <M8ch88l@gmail.com>
 *  MIT Licence
 */
var Te = 9e15, ke = 1e9, ft = "0123456789abcdef", Qe = "2.3025850929940456840179914546843642076011014886287729760333279009675726096773524802359972050895982983419677840422862486334095254650828067566662873690987816894829072083255546808437998948262331985283935053089653777326288461633662222876982198867465436674744042432743651550489343149393914796194044002221051017141748003688084012647080685567743216228355220114804663715659121373450747856947683463616792101806445070648000277502684916746550586856935673420670581136429224554405758925724208241314695689016758940256776311356919292033376587141660230105703089634572075440370847469940168269282808481184289314848524948644871927809676271275775397027668605952496716674183485704422507197965004714951050492214776567636938662976979522110718264549734772662425709429322582798502585509785265383207606726317164309505995087807523710333101197857547331541421808427543863591778117054309827482385045648019095610299291824318237525357709750539565187697510374970888692180205189339507238539205144634197265287286965110862571492198849978748873771345686209167058", Xe = "3.1415926535897932384626433832795028841971693993751058209749445923078164062862089986280348253421170679821480865132823066470938446095505822317253594081284811174502841027019385211055596446229489549303819644288109756659334461284756482337867831652712019091456485669234603486104543266482133936072602491412737245870066063155881748815209209628292540917153643678925903600113305305488204665213841469519415116094330572703657595919530921861173819326117931051185480744623799627495673518857527248912279381830119491298336733624406566430860213949463952247371907021798609437027705392171762931767523846748184676694051320005681271452635608277857713427577896091736371787214684409012249534301465495853710507922796892589235420199561121290219608640344181598136297747713099605187072113499999983729780499510597317328160963185950244594553469083026425223082533446850352619311881710100031378387528865875332083814206171776691473035982534904287554687311595628638823537875937519577818577805321712268066130019278766111959092164201989380952572010654858632789", dt = {
  // These values must be integers within the stated ranges (inclusive).
  // Most of these values can be changed at run-time using the `Decimal.config` method.
  // The maximum number of significant digits of the result of a calculation or base conversion.
  // E.g. `Decimal.config({ precision: 20 });`
  precision: 20,
  // 1 to MAX_DIGITS
  // The rounding mode used when rounding to `precision`.
  //
  // ROUND_UP         0 Away from zero.
  // ROUND_DOWN       1 Towards zero.
  // ROUND_CEIL       2 Towards +Infinity.
  // ROUND_FLOOR      3 Towards -Infinity.
  // ROUND_HALF_UP    4 Towards nearest neighbour. If equidistant, up.
  // ROUND_HALF_DOWN  5 Towards nearest neighbour. If equidistant, down.
  // ROUND_HALF_EVEN  6 Towards nearest neighbour. If equidistant, towards even neighbour.
  // ROUND_HALF_CEIL  7 Towards nearest neighbour. If equidistant, towards +Infinity.
  // ROUND_HALF_FLOOR 8 Towards nearest neighbour. If equidistant, towards -Infinity.
  //
  // E.g.
  // `Decimal.rounding = 4;`
  // `Decimal.rounding = Decimal.ROUND_HALF_UP;`
  rounding: 4,
  // 0 to 8
  // The modulo mode used when calculating the modulus: a mod n.
  // The quotient (q = a / n) is calculated according to the corresponding rounding mode.
  // The remainder (r) is calculated as: r = a - n * q.
  //
  // UP         0 The remainder is positive if the dividend is negative, else is negative.
  // DOWN       1 The remainder has the same sign as the dividend (JavaScript %).
  // FLOOR      3 The remainder has the same sign as the divisor (Python %).
  // HALF_EVEN  6 The IEEE 754 remainder function.
  // EUCLID     9 Euclidian division. q = sign(n) * floor(a / abs(n)). Always positive.
  //
  // Truncated division (1), floored division (3), the IEEE 754 remainder (6), and Euclidian
  // division (9) are commonly used for the modulus operation. The other rounding modes can also
  // be used, but they may not give useful results.
  modulo: 1,
  // 0 to 9
  // The exponent value at and beneath which `toString` returns exponential notation.
  // JavaScript numbers: -7
  toExpNeg: -7,
  // 0 to -EXP_LIMIT
  // The exponent value at and above which `toString` returns exponential notation.
  // JavaScript numbers: 21
  toExpPos: 21,
  // 0 to EXP_LIMIT
  // The minimum exponent value, beneath which underflow to zero occurs.
  // JavaScript numbers: -324  (5e-324)
  minE: -Te,
  // -1 to -EXP_LIMIT
  // The maximum exponent value, above which overflow to Infinity occurs.
  // JavaScript numbers: 308  (1.7976931348623157e+308)
  maxE: Te,
  // 1 to EXP_LIMIT
  // Whether to use cryptographically-secure random number generation, if available.
  crypto: !1
  // true/false
}, Jt, ye, P = !0, tt = "[DecimalError] ", Fe = tt + "Invalid argument: ", $t = tt + "Precision limit exceeded", jt = tt + "crypto unavailable", Qt = "[object Decimal]", re = Math.floor, z = Math.pow, Fr = /^0b([01]+(\.[01]*)?|\.[01]+)(p[+-]?\d+)?$/i, Ar = /^0x([0-9a-f]+(\.[0-9a-f]*)?|\.[0-9a-f]+)(p[+-]?\d+)?$/i, kr = /^0o([0-7]+(\.[0-7]*)?|\.[0-7]+)(p[+-]?\d+)?$/i, Xt = /^(\d+(\.\d*)?|\.\d+)(e[+-]?\d+)?$/i, fe = 1e7, E = 7, xr = 9007199254740991, Vr = Qe.length - 1, pt = Xe.length - 1, m = { toStringTag: Qt };
m.absoluteValue = m.abs = function() {
  var e = new this.constructor(this);
  return e.s < 0 && (e.s = 1), k(e);
};
m.ceil = function() {
  return k(new this.constructor(this), this.e + 1, 2);
};
m.clampedTo = m.clamp = function(e, r) {
  var t, n = this, s = n.constructor;
  if (e = new s(e), r = new s(r), !e.s || !r.s) return new s(NaN);
  if (e.gt(r)) throw Error(Fe + r);
  return t = n.cmp(e), t < 0 ? e : n.cmp(r) > 0 ? r : new s(n);
};
m.comparedTo = m.cmp = function(e) {
  var r, t, n, s, i = this, o = i.d, a = (e = new i.constructor(e)).d, c = i.s, u = e.s;
  if (!o || !a)
    return !c || !u ? NaN : c !== u ? c : o === a ? 0 : !o ^ c < 0 ? 1 : -1;
  if (!o[0] || !a[0]) return o[0] ? c : a[0] ? -u : 0;
  if (c !== u) return c;
  if (i.e !== e.e) return i.e > e.e ^ c < 0 ? 1 : -1;
  for (n = o.length, s = a.length, r = 0, t = n < s ? n : s; r < t; ++r)
    if (o[r] !== a[r]) return o[r] > a[r] ^ c < 0 ? 1 : -1;
  return n === s ? 0 : n > s ^ c < 0 ? 1 : -1;
};
m.cosine = m.cos = function() {
  var e, r, t = this, n = t.constructor;
  return t.d ? t.d[0] ? (e = n.precision, r = n.rounding, n.precision = e + Math.max(t.e, t.sd()) + E, n.rounding = 1, t = Er(n, er(n, t)), n.precision = e, n.rounding = r, k(ye == 2 || ye == 3 ? t.neg() : t, e, r, !0)) : new n(1) : new n(NaN);
};
m.cubeRoot = m.cbrt = function() {
  var e, r, t, n, s, i, o, a, c, u, d = this, p = d.constructor;
  if (!d.isFinite() || d.isZero()) return new p(d);
  for (P = !1, i = d.s * z(d.s * d, 1 / 3), !i || Math.abs(i) == 1 / 0 ? (t = ee(d.d), e = d.e, (i = (e - t.length + 1) % 3) && (t += i == 1 || i == -2 ? "0" : "00"), i = z(t, 1 / 3), e = re((e + 1) / 3) - (e % 3 == (e < 0 ? -1 : 2)), i == 1 / 0 ? t = "5e" + e : (t = i.toExponential(), t = t.slice(0, t.indexOf("e") + 1) + e), n = new p(t), n.s = d.s) : n = new p(i.toString()), o = (e = p.precision) + 3; ; )
    if (a = n, c = a.times(a).times(a), u = c.plus(d), n = B(u.plus(d).times(a), u.plus(c), o + 2, 1), ee(a.d).slice(0, o) === (t = ee(n.d)).slice(0, o))
      if (t = t.slice(o - 3, o + 1), t == "9999" || !s && t == "4999") {
        if (!s && (k(a, e + 1, 0), a.times(a).times(a).eq(d))) {
          n = a;
          break;
        }
        o += 4, s = 1;
      } else {
        (!+t || !+t.slice(1) && t.charAt(0) == "5") && (k(n, e + 1, 1), r = !n.times(n).times(n).eq(d));
        break;
      }
  return P = !0, k(n, e, p.rounding, r);
};
m.decimalPlaces = m.dp = function() {
  var e, r = this.d, t = NaN;
  if (r) {
    if (e = r.length - 1, t = (e - re(this.e / E)) * E, e = r[e], e) for (; e % 10 == 0; e /= 10) t--;
    t < 0 && (t = 0);
  }
  return t;
};
m.dividedBy = m.div = function(e) {
  return B(this, new this.constructor(e));
};
m.dividedToIntegerBy = m.divToInt = function(e) {
  var r = this, t = r.constructor;
  return k(B(r, new t(e), 0, 1, 1), t.precision, t.rounding);
};
m.equals = m.eq = function(e) {
  return this.cmp(e) === 0;
};
m.floor = function() {
  return k(new this.constructor(this), this.e + 1, 3);
};
m.greaterThan = m.gt = function(e) {
  return this.cmp(e) > 0;
};
m.greaterThanOrEqualTo = m.gte = function(e) {
  var r = this.cmp(e);
  return r == 1 || r === 0;
};
m.hyperbolicCosine = m.cosh = function() {
  var e, r, t, n, s, i = this, o = i.constructor, a = new o(1);
  if (!i.isFinite()) return new o(i.s ? 1 / 0 : NaN);
  if (i.isZero()) return a;
  t = o.precision, n = o.rounding, o.precision = t + Math.max(i.e, i.sd()) + 4, o.rounding = 1, s = i.d.length, s < 32 ? (e = Math.ceil(s / 3), r = (1 / nt(4, e)).toString()) : (e = 16, r = "2.3283064365386962890625e-10"), i = Ye(o, 1, i.times(r), new o(1), !0);
  for (var c, u = e, d = new o(8); u--; )
    c = i.times(i), i = a.minus(c.times(d.minus(c.times(d))));
  return k(i, o.precision = t, o.rounding = n, !0);
};
m.hyperbolicSine = m.sinh = function() {
  var e, r, t, n, s = this, i = s.constructor;
  if (!s.isFinite() || s.isZero()) return new i(s);
  if (r = i.precision, t = i.rounding, i.precision = r + Math.max(s.e, s.sd()) + 4, i.rounding = 1, n = s.d.length, n < 3)
    s = Ye(i, 2, s, s, !0);
  else {
    e = 1.4 * Math.sqrt(n), e = e > 16 ? 16 : e | 0, s = s.times(1 / nt(5, e)), s = Ye(i, 2, s, s, !0);
    for (var o, a = new i(5), c = new i(16), u = new i(20); e--; )
      o = s.times(s), s = s.times(a.plus(o.times(c.times(o).plus(u))));
  }
  return i.precision = r, i.rounding = t, k(s, r, t, !0);
};
m.hyperbolicTangent = m.tanh = function() {
  var e, r, t = this, n = t.constructor;
  return t.isFinite() ? t.isZero() ? new n(t) : (e = n.precision, r = n.rounding, n.precision = e + 7, n.rounding = 1, B(t.sinh(), t.cosh(), n.precision = e, n.rounding = r)) : new n(t.s);
};
m.inverseCosine = m.acos = function() {
  var e = this, r = e.constructor, t = e.abs().cmp(1), n = r.precision, s = r.rounding;
  return t !== -1 ? t === 0 ? e.isNeg() ? he(r, n, s) : new r(0) : new r(NaN) : e.isZero() ? he(r, n + 4, s).times(0.5) : (r.precision = n + 6, r.rounding = 1, e = new r(1).minus(e).div(e.plus(1)).sqrt().atan(), r.precision = n, r.rounding = s, e.times(2));
};
m.inverseHyperbolicCosine = m.acosh = function() {
  var e, r, t = this, n = t.constructor;
  return t.lte(1) ? new n(t.eq(1) ? 0 : NaN) : t.isFinite() ? (e = n.precision, r = n.rounding, n.precision = e + Math.max(Math.abs(t.e), t.sd()) + 4, n.rounding = 1, P = !1, t = t.times(t).minus(1).sqrt().plus(t), P = !0, n.precision = e, n.rounding = r, t.ln()) : new n(t);
};
m.inverseHyperbolicSine = m.asinh = function() {
  var e, r, t = this, n = t.constructor;
  return !t.isFinite() || t.isZero() ? new n(t) : (e = n.precision, r = n.rounding, n.precision = e + 2 * Math.max(Math.abs(t.e), t.sd()) + 6, n.rounding = 1, P = !1, t = t.times(t).plus(1).sqrt().plus(t), P = !0, n.precision = e, n.rounding = r, t.ln());
};
m.inverseHyperbolicTangent = m.atanh = function() {
  var e, r, t, n, s = this, i = s.constructor;
  return s.isFinite() ? s.e >= 0 ? new i(s.abs().eq(1) ? s.s / 0 : s.isZero() ? s : NaN) : (e = i.precision, r = i.rounding, n = s.sd(), Math.max(n, e) < 2 * -s.e - 1 ? k(new i(s), e, r, !0) : (i.precision = t = n - s.e, s = B(s.plus(1), new i(1).minus(s), t + e, 1), i.precision = e + 4, i.rounding = 1, s = s.ln(), i.precision = e, i.rounding = r, s.times(0.5))) : new i(NaN);
};
m.inverseSine = m.asin = function() {
  var e, r, t, n, s = this, i = s.constructor;
  return s.isZero() ? new i(s) : (r = s.abs().cmp(1), t = i.precision, n = i.rounding, r !== -1 ? r === 0 ? (e = he(i, t + 4, n).times(0.5), e.s = s.s, e) : new i(NaN) : (i.precision = t + 6, i.rounding = 1, s = s.div(new i(1).minus(s.times(s)).sqrt().plus(1)).atan(), i.precision = t, i.rounding = n, s.times(2)));
};
m.inverseTangent = m.atan = function() {
  var e, r, t, n, s, i, o, a, c, u = this, d = u.constructor, p = d.precision, h = d.rounding;
  if (u.isFinite()) {
    if (u.isZero())
      return new d(u);
    if (u.abs().eq(1) && p + 4 <= pt)
      return o = he(d, p + 4, h).times(0.25), o.s = u.s, o;
  } else {
    if (!u.s) return new d(NaN);
    if (p + 4 <= pt)
      return o = he(d, p + 4, h).times(0.5), o.s = u.s, o;
  }
  for (d.precision = a = p + 10, d.rounding = 1, t = Math.min(28, a / E + 2 | 0), e = t; e; --e) u = u.div(u.times(u).plus(1).sqrt().plus(1));
  for (P = !1, r = Math.ceil(a / E), n = 1, c = u.times(u), o = new d(u), s = u; e !== -1; )
    if (s = s.times(c), i = o.minus(s.div(n += 2)), s = s.times(c), o = i.plus(s.div(n += 2)), o.d[r] !== void 0) for (e = r; o.d[e] === i.d[e] && e--; ) ;
  return t && (o = o.times(2 << t - 1)), P = !0, k(o, d.precision = p, d.rounding = h, !0);
};
m.isFinite = function() {
  return !!this.d;
};
m.isInteger = m.isInt = function() {
  return !!this.d && re(this.e / E) > this.d.length - 2;
};
m.isNaN = function() {
  return !this.s;
};
m.isNegative = m.isNeg = function() {
  return this.s < 0;
};
m.isPositive = m.isPos = function() {
  return this.s > 0;
};
m.isZero = function() {
  return !!this.d && this.d[0] === 0;
};
m.lessThan = m.lt = function(e) {
  return this.cmp(e) < 0;
};
m.lessThanOrEqualTo = m.lte = function(e) {
  return this.cmp(e) < 1;
};
m.logarithm = m.log = function(e) {
  var r, t, n, s, i, o, a, c, u = this, d = u.constructor, p = d.precision, h = d.rounding, g = 5;
  if (e == null)
    e = new d(10), r = !0;
  else {
    if (e = new d(e), t = e.d, e.s < 0 || !t || !t[0] || e.eq(1)) return new d(NaN);
    r = e.eq(10);
  }
  if (t = u.d, u.s < 0 || !t || !t[0] || u.eq(1))
    return new d(t && !t[0] ? -1 / 0 : u.s != 1 ? NaN : t ? 0 : 1 / 0);
  if (r)
    if (t.length > 1)
      i = !0;
    else {
      for (s = t[0]; s % 10 === 0; ) s /= 10;
      i = s !== 1;
    }
  if (P = !1, a = p + g, o = Me(u, a), n = r ? Ze(d, a + 10) : Me(e, a), c = B(o, n, a, 1), We(c.d, s = p, h))
    do
      if (a += 10, o = Me(u, a), n = r ? Ze(d, a + 10) : Me(e, a), c = B(o, n, a, 1), !i) {
        +ee(c.d).slice(s + 1, s + 15) + 1 == 1e14 && (c = k(c, p + 1, 0));
        break;
      }
    while (We(c.d, s += 10, h));
  return P = !0, k(c, p, h);
};
m.minus = m.sub = function(e) {
  var r, t, n, s, i, o, a, c, u, d, p, h, g = this, D = g.constructor;
  if (e = new D(e), !g.d || !e.d)
    return !g.s || !e.s ? e = new D(NaN) : g.d ? e.s = -e.s : e = new D(e.d || g.s !== e.s ? g : NaN), e;
  if (g.s != e.s)
    return e.s = -e.s, g.plus(e);
  if (u = g.d, h = e.d, a = D.precision, c = D.rounding, !u[0] || !h[0]) {
    if (h[0]) e.s = -e.s;
    else if (u[0]) e = new D(g);
    else return new D(c === 3 ? -0 : 0);
    return P ? k(e, a, c) : e;
  }
  if (t = re(e.e / E), d = re(g.e / E), u = u.slice(), i = d - t, i) {
    for (p = i < 0, p ? (r = u, i = -i, o = h.length) : (r = h, t = d, o = u.length), n = Math.max(Math.ceil(a / E), o) + 2, i > n && (i = n, r.length = 1), r.reverse(), n = i; n--; ) r.push(0);
    r.reverse();
  } else {
    for (n = u.length, o = h.length, p = n < o, p && (o = n), n = 0; n < o; n++)
      if (u[n] != h[n]) {
        p = u[n] < h[n];
        break;
      }
    i = 0;
  }
  for (p && (r = u, u = h, h = r, e.s = -e.s), o = u.length, n = h.length - o; n > 0; --n) u[o++] = 0;
  for (n = h.length; n > i; ) {
    if (u[--n] < h[n]) {
      for (s = n; s && u[--s] === 0; ) u[s] = fe - 1;
      --u[s], u[n] += fe;
    }
    u[n] -= h[n];
  }
  for (; u[--o] === 0; ) u.pop();
  for (; u[0] === 0; u.shift()) --t;
  return u[0] ? (e.d = u, e.e = rt(u, t), P ? k(e, a, c) : e) : new D(c === 3 ? -0 : 0);
};
m.modulo = m.mod = function(e) {
  var r, t = this, n = t.constructor;
  return e = new n(e), !t.d || !e.s || e.d && !e.d[0] ? new n(NaN) : !e.d || t.d && !t.d[0] ? k(new n(t), n.precision, n.rounding) : (P = !1, n.modulo == 9 ? (r = B(t, e.abs(), 0, 3, 1), r.s *= e.s) : r = B(t, e, 0, n.modulo, 1), r = r.times(e), P = !0, t.minus(r));
};
m.naturalExponential = m.exp = function() {
  return ht(this);
};
m.naturalLogarithm = m.ln = function() {
  return Me(this);
};
m.negated = m.neg = function() {
  var e = new this.constructor(this);
  return e.s = -e.s, k(e);
};
m.plus = m.add = function(e) {
  var r, t, n, s, i, o, a, c, u, d, p = this, h = p.constructor;
  if (e = new h(e), !p.d || !e.d)
    return !p.s || !e.s ? e = new h(NaN) : p.d || (e = new h(e.d || p.s === e.s ? p : NaN)), e;
  if (p.s != e.s)
    return e.s = -e.s, p.minus(e);
  if (u = p.d, d = e.d, a = h.precision, c = h.rounding, !u[0] || !d[0])
    return d[0] || (e = new h(p)), P ? k(e, a, c) : e;
  if (i = re(p.e / E), n = re(e.e / E), u = u.slice(), s = i - n, s) {
    for (s < 0 ? (t = u, s = -s, o = d.length) : (t = d, n = i, o = u.length), i = Math.ceil(a / E), o = i > o ? i + 1 : o + 1, s > o && (s = o, t.length = 1), t.reverse(); s--; ) t.push(0);
    t.reverse();
  }
  for (o = u.length, s = d.length, o - s < 0 && (s = o, t = d, d = u, u = t), r = 0; s; )
    r = (u[--s] = u[s] + d[s] + r) / fe | 0, u[s] %= fe;
  for (r && (u.unshift(r), ++n), o = u.length; u[--o] == 0; ) u.pop();
  return e.d = u, e.e = rt(u, n), P ? k(e, a, c) : e;
};
m.precision = m.sd = function(e) {
  var r, t = this;
  if (e !== void 0 && e !== !!e && e !== 1 && e !== 0) throw Error(Fe + e);
  return t.d ? (r = Zt(t.d), e && t.e + 1 > r && (r = t.e + 1)) : r = NaN, r;
};
m.round = function() {
  var e = this, r = e.constructor;
  return k(new r(e), e.e + 1, r.rounding);
};
m.sine = m.sin = function() {
  var e, r, t = this, n = t.constructor;
  return t.isFinite() ? t.isZero() ? new n(t) : (e = n.precision, r = n.rounding, n.precision = e + Math.max(t.e, t.sd()) + E, n.rounding = 1, t = Or(n, er(n, t)), n.precision = e, n.rounding = r, k(ye > 2 ? t.neg() : t, e, r, !0)) : new n(NaN);
};
m.squareRoot = m.sqrt = function() {
  var e, r, t, n, s, i, o = this, a = o.d, c = o.e, u = o.s, d = o.constructor;
  if (u !== 1 || !a || !a[0])
    return new d(!u || u < 0 && (!a || a[0]) ? NaN : a ? o : 1 / 0);
  for (P = !1, u = Math.sqrt(+o), u == 0 || u == 1 / 0 ? (r = ee(a), (r.length + c) % 2 == 0 && (r += "0"), u = Math.sqrt(r), c = re((c + 1) / 2) - (c < 0 || c % 2), u == 1 / 0 ? r = "5e" + c : (r = u.toExponential(), r = r.slice(0, r.indexOf("e") + 1) + c), n = new d(r)) : n = new d(u.toString()), t = (c = d.precision) + 3; ; )
    if (i = n, n = i.plus(B(o, i, t + 2, 1)).times(0.5), ee(i.d).slice(0, t) === (r = ee(n.d)).slice(0, t))
      if (r = r.slice(t - 3, t + 1), r == "9999" || !s && r == "4999") {
        if (!s && (k(i, c + 1, 0), i.times(i).eq(o))) {
          n = i;
          break;
        }
        t += 4, s = 1;
      } else {
        (!+r || !+r.slice(1) && r.charAt(0) == "5") && (k(n, c + 1, 1), e = !n.times(n).eq(o));
        break;
      }
  return P = !0, k(n, c, d.rounding, e);
};
m.tangent = m.tan = function() {
  var e, r, t = this, n = t.constructor;
  return t.isFinite() ? t.isZero() ? new n(t) : (e = n.precision, r = n.rounding, n.precision = e + 10, n.rounding = 1, t = t.sin(), t.s = 1, t = B(t, new n(1).minus(t.times(t)).sqrt(), e + 10, 0), n.precision = e, n.rounding = r, k(ye == 2 || ye == 4 ? t.neg() : t, e, r, !0)) : new n(NaN);
};
m.times = m.mul = function(e) {
  var r, t, n, s, i, o, a, c, u, d = this, p = d.constructor, h = d.d, g = (e = new p(e)).d;
  if (e.s *= d.s, !h || !h[0] || !g || !g[0])
    return new p(!e.s || h && !h[0] && !g || g && !g[0] && !h ? NaN : !h || !g ? e.s / 0 : e.s * 0);
  for (t = re(d.e / E) + re(e.e / E), c = h.length, u = g.length, c < u && (i = h, h = g, g = i, o = c, c = u, u = o), i = [], o = c + u, n = o; n--; ) i.push(0);
  for (n = u; --n >= 0; ) {
    for (r = 0, s = c + n; s > n; )
      a = i[s] + g[n] * h[s - n - 1] + r, i[s--] = a % fe | 0, r = a / fe | 0;
    i[s] = (i[s] + r) % fe | 0;
  }
  for (; !i[--o]; ) i.pop();
  return r ? ++t : i.shift(), e.d = i, e.e = rt(i, t), P ? k(e, p.precision, p.rounding) : e;
};
m.toBinary = function(e, r) {
  return Mt(this, 2, e, r);
};
m.toDecimalPlaces = m.toDP = function(e, r) {
  var t = this, n = t.constructor;
  return t = new n(t), e === void 0 ? t : (ie(e, 0, ke), r === void 0 ? r = n.rounding : ie(r, 0, 8), k(t, e + t.e + 1, r));
};
m.toExponential = function(e, r) {
  var t, n = this, s = n.constructor;
  return e === void 0 ? t = me(n, !0) : (ie(e, 0, ke), r === void 0 ? r = s.rounding : ie(r, 0, 8), n = k(new s(n), e + 1, r), t = me(n, !0, e + 1)), n.isNeg() && !n.isZero() ? "-" + t : t;
};
m.toFixed = function(e, r) {
  var t, n, s = this, i = s.constructor;
  return e === void 0 ? t = me(s) : (ie(e, 0, ke), r === void 0 ? r = i.rounding : ie(r, 0, 8), n = k(new i(s), e + s.e + 1, r), t = me(n, !1, e + n.e + 1)), s.isNeg() && !s.isZero() ? "-" + t : t;
};
m.toFraction = function(e) {
  var r, t, n, s, i, o, a, c, u, d, p, h, g = this, D = g.d, N = g.constructor;
  if (!D) return new N(g);
  if (u = t = new N(1), n = c = new N(0), r = new N(n), i = r.e = Zt(D) - g.e - 1, o = i % E, r.d[0] = z(10, o < 0 ? E + o : o), e == null)
    e = i > 0 ? r : u;
  else {
    if (a = new N(e), !a.isInt() || a.lt(u)) throw Error(Fe + a);
    e = a.gt(r) ? i > 0 ? r : u : a;
  }
  for (P = !1, a = new N(ee(D)), d = N.precision, N.precision = i = D.length * E * 2; p = B(a, r, 0, 1, 1), s = t.plus(p.times(n)), s.cmp(e) != 1; )
    t = n, n = s, s = u, u = c.plus(p.times(s)), c = s, s = r, r = a.minus(p.times(s)), a = s;
  return s = B(e.minus(t), n, 0, 1, 1), c = c.plus(s.times(u)), t = t.plus(s.times(n)), c.s = u.s = g.s, h = B(u, n, i, 1).minus(g).abs().cmp(B(c, t, i, 1).minus(g).abs()) < 1 ? [u, n] : [c, t], N.precision = d, P = !0, h;
};
m.toHexadecimal = m.toHex = function(e, r) {
  return Mt(this, 16, e, r);
};
m.toNearest = function(e, r) {
  var t = this, n = t.constructor;
  if (t = new n(t), e == null) {
    if (!t.d) return t;
    e = new n(1), r = n.rounding;
  } else {
    if (e = new n(e), r === void 0 ? r = n.rounding : ie(r, 0, 8), !t.d) return e.s ? t : e;
    if (!e.d)
      return e.s && (e.s = t.s), e;
  }
  return e.d[0] ? (P = !1, t = B(t, e, 0, r, 1).times(e), P = !0, k(t)) : (e.s = t.s, t = e), t;
};
m.toNumber = function() {
  return +this;
};
m.toOctal = function(e, r) {
  return Mt(this, 8, e, r);
};
m.toPower = m.pow = function(e) {
  var r, t, n, s, i, o, a = this, c = a.constructor, u = +(e = new c(e));
  if (!a.d || !e.d || !a.d[0] || !e.d[0]) return new c(z(+a, u));
  if (a = new c(a), a.eq(1)) return a;
  if (n = c.precision, i = c.rounding, e.eq(1)) return k(a, n, i);
  if (r = re(e.e / E), r >= e.d.length - 1 && (t = u < 0 ? -u : u) <= xr)
    return s = zt(c, a, t, n), e.s < 0 ? new c(1).div(s) : k(s, n, i);
  if (o = a.s, o < 0) {
    if (r < e.d.length - 1) return new c(NaN);
    if ((e.d[r] & 1) == 0 && (o = 1), a.e == 0 && a.d[0] == 1 && a.d.length == 1)
      return a.s = o, a;
  }
  return t = z(+a, u), r = t == 0 || !isFinite(t) ? re(u * (Math.log("0." + ee(a.d)) / Math.LN10 + a.e + 1)) : new c(t + "").e, r > c.maxE + 1 || r < c.minE - 1 ? new c(r > 0 ? o / 0 : 0) : (P = !1, c.rounding = a.s = 1, t = Math.min(12, (r + "").length), s = ht(e.times(Me(a, n + t)), n), s.d && (s = k(s, n + 5, 1), We(s.d, n, i) && (r = n + 10, s = k(ht(e.times(Me(a, r + t)), r), r + 5, 1), +ee(s.d).slice(n + 1, n + 15) + 1 == 1e14 && (s = k(s, n + 1, 0)))), s.s = o, P = !0, c.rounding = i, k(s, n, i));
};
m.toPrecision = function(e, r) {
  var t, n = this, s = n.constructor;
  return e === void 0 ? t = me(n, n.e <= s.toExpNeg || n.e >= s.toExpPos) : (ie(e, 1, ke), r === void 0 ? r = s.rounding : ie(r, 0, 8), n = k(new s(n), e, r), t = me(n, e <= n.e || n.e <= s.toExpNeg, e)), n.isNeg() && !n.isZero() ? "-" + t : t;
};
m.toSignificantDigits = m.toSD = function(e, r) {
  var t = this, n = t.constructor;
  return e === void 0 ? (e = n.precision, r = n.rounding) : (ie(e, 1, ke), r === void 0 ? r = n.rounding : ie(r, 0, 8)), k(new n(t), e, r);
};
m.toString = function() {
  var e = this, r = e.constructor, t = me(e, e.e <= r.toExpNeg || e.e >= r.toExpPos);
  return e.isNeg() && !e.isZero() ? "-" + t : t;
};
m.truncated = m.trunc = function() {
  return k(new this.constructor(this), this.e + 1, 1);
};
m.valueOf = m.toJSON = function() {
  var e = this, r = e.constructor, t = me(e, e.e <= r.toExpNeg || e.e >= r.toExpPos);
  return e.isNeg() ? "-" + t : t;
};
function ee(e) {
  var r, t, n, s = e.length - 1, i = "", o = e[0];
  if (s > 0) {
    for (i += o, r = 1; r < s; r++)
      n = e[r] + "", t = E - n.length, t && (i += Ne(t)), i += n;
    o = e[r], n = o + "", t = E - n.length, t && (i += Ne(t));
  } else if (o === 0)
    return "0";
  for (; o % 10 === 0; ) o /= 10;
  return i + o;
}
function ie(e, r, t) {
  if (e !== ~~e || e < r || e > t)
    throw Error(Fe + e);
}
function We(e, r, t, n) {
  var s, i, o, a;
  for (i = e[0]; i >= 10; i /= 10) --r;
  return --r < 0 ? (r += E, s = 0) : (s = Math.ceil((r + 1) / E), r %= E), i = z(10, E - r), a = e[s] % i | 0, n == null ? r < 3 ? (r == 0 ? a = a / 100 | 0 : r == 1 && (a = a / 10 | 0), o = t < 4 && a == 99999 || t > 3 && a == 49999 || a == 5e4 || a == 0) : o = (t < 4 && a + 1 == i || t > 3 && a + 1 == i / 2) && (e[s + 1] / i / 100 | 0) == z(10, r - 2) - 1 || (a == i / 2 || a == 0) && (e[s + 1] / i / 100 | 0) == 0 : r < 4 ? (r == 0 ? a = a / 1e3 | 0 : r == 1 ? a = a / 100 | 0 : r == 2 && (a = a / 10 | 0), o = (n || t < 4) && a == 9999 || !n && t > 3 && a == 4999) : o = ((n || t < 4) && a + 1 == i || !n && t > 3 && a + 1 == i / 2) && (e[s + 1] / i / 1e3 | 0) == z(10, r - 3) - 1, o;
}
function Ue(e, r, t) {
  for (var n, s = [0], i, o = 0, a = e.length; o < a; ) {
    for (i = s.length; i--; ) s[i] *= r;
    for (s[0] += ft.indexOf(e.charAt(o++)), n = 0; n < s.length; n++)
      s[n] > t - 1 && (s[n + 1] === void 0 && (s[n + 1] = 0), s[n + 1] += s[n] / t | 0, s[n] %= t);
  }
  return s.reverse();
}
function Er(e, r) {
  var t, n, s;
  if (r.isZero()) return r;
  n = r.d.length, n < 32 ? (t = Math.ceil(n / 3), s = (1 / nt(4, t)).toString()) : (t = 16, s = "2.3283064365386962890625e-10"), e.precision += t, r = Ye(e, 1, r.times(s), new e(1));
  for (var i = t; i--; ) {
    var o = r.times(r);
    r = o.times(o).minus(o).times(8).plus(1);
  }
  return e.precision -= t, r;
}
var B = /* @__PURE__ */ function() {
  function e(n, s, i) {
    var o, a = 0, c = n.length;
    for (n = n.slice(); c--; )
      o = n[c] * s + a, n[c] = o % i | 0, a = o / i | 0;
    return a && n.unshift(a), n;
  }
  function r(n, s, i, o) {
    var a, c;
    if (i != o)
      c = i > o ? 1 : -1;
    else
      for (a = c = 0; a < i; a++)
        if (n[a] != s[a]) {
          c = n[a] > s[a] ? 1 : -1;
          break;
        }
    return c;
  }
  function t(n, s, i, o) {
    for (var a = 0; i--; )
      n[i] -= a, a = n[i] < s[i] ? 1 : 0, n[i] = a * o + n[i] - s[i];
    for (; !n[0] && n.length > 1; ) n.shift();
  }
  return function(n, s, i, o, a, c) {
    var u, d, p, h, g, D, N, T, F, y, b, I, x, V, C, Y, H, q, Q, oe, W = n.constructor, Pe = n.s == s.s ? 1 : -1, L = n.d, _ = s.d;
    if (!L || !L[0] || !_ || !_[0])
      return new W(
        // Return NaN if either NaN, or both Infinity or 0.
        !n.s || !s.s || (L ? _ && L[0] == _[0] : !_) ? NaN : (
          // Return ±0 if x is 0 or y is ±Infinity, or return ±Infinity as y is 0.
          L && L[0] == 0 || !_ ? Pe * 0 : Pe / 0
        )
      );
    for (c ? (g = 1, d = n.e - s.e) : (c = fe, g = E, d = re(n.e / g) - re(s.e / g)), Q = _.length, H = L.length, F = new W(Pe), y = F.d = [], p = 0; _[p] == (L[p] || 0); p++) ;
    if (_[p] > (L[p] || 0) && d--, i == null ? (V = i = W.precision, o = W.rounding) : a ? V = i + (n.e - s.e) + 1 : V = i, V < 0)
      y.push(1), D = !0;
    else {
      if (V = V / g + 2 | 0, p = 0, Q == 1) {
        for (h = 0, _ = _[0], V++; (p < H || h) && V--; p++)
          C = h * c + (L[p] || 0), y[p] = C / _ | 0, h = C % _ | 0;
        D = h || p < H;
      } else {
        for (h = c / (_[0] + 1) | 0, h > 1 && (_ = e(_, h, c), L = e(L, h, c), Q = _.length, H = L.length), Y = Q, b = L.slice(0, Q), I = b.length; I < Q; ) b[I++] = 0;
        oe = _.slice(), oe.unshift(0), q = _[0], _[1] >= c / 2 && ++q;
        do
          h = 0, u = r(_, b, Q, I), u < 0 ? (x = b[0], Q != I && (x = x * c + (b[1] || 0)), h = x / q | 0, h > 1 ? (h >= c && (h = c - 1), N = e(_, h, c), T = N.length, I = b.length, u = r(N, b, T, I), u == 1 && (h--, t(N, Q < T ? oe : _, T, c))) : (h == 0 && (u = h = 1), N = _.slice()), T = N.length, T < I && N.unshift(0), t(b, N, I, c), u == -1 && (I = b.length, u = r(_, b, Q, I), u < 1 && (h++, t(b, Q < I ? oe : _, I, c))), I = b.length) : u === 0 && (h++, b = [0]), y[p++] = h, u && b[0] ? b[I++] = L[Y] || 0 : (b = [L[Y]], I = 1);
        while ((Y++ < H || b[0] !== void 0) && V--);
        D = b[0] !== void 0;
      }
      y[0] || y.shift();
    }
    if (g == 1)
      F.e = d, Jt = D;
    else {
      for (p = 1, h = y[0]; h >= 10; h /= 10) p++;
      F.e = p + d * g - 1, k(F, a ? i + F.e + 1 : i, o, D);
    }
    return F;
  };
}();
function k(e, r, t, n) {
  var s, i, o, a, c, u, d, p, h, g = e.constructor;
  e: if (r != null) {
    if (p = e.d, !p) return e;
    for (s = 1, a = p[0]; a >= 10; a /= 10) s++;
    if (i = r - s, i < 0)
      i += E, o = r, d = p[h = 0], c = d / z(10, s - o - 1) % 10 | 0;
    else if (h = Math.ceil((i + 1) / E), a = p.length, h >= a)
      if (n) {
        for (; a++ <= h; ) p.push(0);
        d = c = 0, s = 1, i %= E, o = i - E + 1;
      } else
        break e;
    else {
      for (d = a = p[h], s = 1; a >= 10; a /= 10) s++;
      i %= E, o = i - E + s, c = o < 0 ? 0 : d / z(10, s - o - 1) % 10 | 0;
    }
    if (n = n || r < 0 || p[h + 1] !== void 0 || (o < 0 ? d : d % z(10, s - o - 1)), u = t < 4 ? (c || n) && (t == 0 || t == (e.s < 0 ? 3 : 2)) : c > 5 || c == 5 && (t == 4 || n || t == 6 && // Check whether the digit to the left of the rounding digit is odd.
    (i > 0 ? o > 0 ? d / z(10, s - o) : 0 : p[h - 1]) % 10 & 1 || t == (e.s < 0 ? 8 : 7)), r < 1 || !p[0])
      return p.length = 0, u ? (r -= e.e + 1, p[0] = z(10, (E - r % E) % E), e.e = -r || 0) : p[0] = e.e = 0, e;
    if (i == 0 ? (p.length = h, a = 1, h--) : (p.length = h + 1, a = z(10, E - i), p[h] = o > 0 ? (d / z(10, s - o) % z(10, o) | 0) * a : 0), u)
      for (; ; )
        if (h == 0) {
          for (i = 1, o = p[0]; o >= 10; o /= 10) i++;
          for (o = p[0] += a, a = 1; o >= 10; o /= 10) a++;
          i != a && (e.e++, p[0] == fe && (p[0] = 1));
          break;
        } else {
          if (p[h] += a, p[h] != fe) break;
          p[h--] = 0, a = 1;
        }
    for (i = p.length; p[--i] === 0; ) p.pop();
  }
  return P && (e.e > g.maxE ? (e.d = null, e.e = NaN) : e.e < g.minE && (e.e = 0, e.d = [0])), e;
}
function me(e, r, t) {
  if (!e.isFinite()) return Kt(e);
  var n, s = e.e, i = ee(e.d), o = i.length;
  return r ? (t && (n = t - o) > 0 ? i = i.charAt(0) + "." + i.slice(1) + Ne(n) : o > 1 && (i = i.charAt(0) + "." + i.slice(1)), i = i + (e.e < 0 ? "e" : "e+") + e.e) : s < 0 ? (i = "0." + Ne(-s - 1) + i, t && (n = t - o) > 0 && (i += Ne(n))) : s >= o ? (i += Ne(s + 1 - o), t && (n = t - s - 1) > 0 && (i = i + "." + Ne(n))) : ((n = s + 1) < o && (i = i.slice(0, n) + "." + i.slice(n)), t && (n = t - o) > 0 && (s + 1 === o && (i += "."), i += Ne(n))), i;
}
function rt(e, r) {
  var t = e[0];
  for (r *= E; t >= 10; t /= 10) r++;
  return r;
}
function Ze(e, r, t) {
  if (r > Vr)
    throw P = !0, t && (e.precision = t), Error($t);
  return k(new e(Qe), r, 1, !0);
}
function he(e, r, t) {
  if (r > pt) throw Error($t);
  return k(new e(Xe), r, t, !0);
}
function Zt(e) {
  var r = e.length - 1, t = r * E + 1;
  if (r = e[r], r) {
    for (; r % 10 == 0; r /= 10) t--;
    for (r = e[0]; r >= 10; r /= 10) t++;
  }
  return t;
}
function Ne(e) {
  for (var r = ""; e--; ) r += "0";
  return r;
}
function zt(e, r, t, n) {
  var s, i = new e(1), o = Math.ceil(n / E + 4);
  for (P = !1; ; ) {
    if (t % 2 && (i = i.times(r), Ct(i.d, o) && (s = !0)), t = re(t / 2), t === 0) {
      t = i.d.length - 1, s && i.d[t] === 0 && ++i.d[t];
      break;
    }
    r = r.times(r), Ct(r.d, o);
  }
  return P = !0, i;
}
function Tt(e) {
  return e.d[e.d.length - 1] & 1;
}
function Gt(e, r, t) {
  for (var n, s, i = new e(r[0]), o = 0; ++o < r.length; ) {
    if (s = new e(r[o]), !s.s) {
      i = s;
      break;
    }
    n = i.cmp(s), (n === t || n === 0 && i.s === t) && (i = s);
  }
  return i;
}
function ht(e, r) {
  var t, n, s, i, o, a, c, u = 0, d = 0, p = 0, h = e.constructor, g = h.rounding, D = h.precision;
  if (!e.d || !e.d[0] || e.e > 17)
    return new h(e.d ? e.d[0] ? e.s < 0 ? 0 : 1 / 0 : 1 : e.s ? e.s < 0 ? 0 : e : NaN);
  for (r == null ? (P = !1, c = D) : c = r, a = new h(0.03125); e.e > -2; )
    e = e.times(a), p += 5;
  for (n = Math.log(z(2, p)) / Math.LN10 * 2 + 5 | 0, c += n, t = i = o = new h(1), h.precision = c; ; ) {
    if (i = k(i.times(e), c, 1), t = t.times(++d), a = o.plus(B(i, t, c, 1)), ee(a.d).slice(0, c) === ee(o.d).slice(0, c)) {
      for (s = p; s--; ) o = k(o.times(o), c, 1);
      if (r == null)
        if (u < 3 && We(o.d, c - n, g, u))
          h.precision = c += 10, t = i = a = new h(1), d = 0, u++;
        else
          return k(o, h.precision = D, g, P = !0);
      else
        return h.precision = D, o;
    }
    o = a;
  }
}
function Me(e, r) {
  var t, n, s, i, o, a, c, u, d, p, h, g = 1, D = 10, N = e, T = N.d, F = N.constructor, y = F.rounding, b = F.precision;
  if (N.s < 0 || !T || !T[0] || !N.e && T[0] == 1 && T.length == 1)
    return new F(T && !T[0] ? -1 / 0 : N.s != 1 ? NaN : T ? 0 : N);
  if (r == null ? (P = !1, d = b) : d = r, F.precision = d += D, t = ee(T), n = t.charAt(0), Math.abs(i = N.e) < 15e14) {
    for (; n < 7 && n != 1 || n == 1 && t.charAt(1) > 3; )
      N = N.times(e), t = ee(N.d), n = t.charAt(0), g++;
    i = N.e, n > 1 ? (N = new F("0." + t), i++) : N = new F(n + "." + t.slice(1));
  } else
    return u = Ze(F, d + 2, b).times(i + ""), N = Me(new F(n + "." + t.slice(1)), d - D).plus(u), F.precision = b, r == null ? k(N, b, y, P = !0) : N;
  for (p = N, c = o = N = B(N.minus(1), N.plus(1), d, 1), h = k(N.times(N), d, 1), s = 3; ; ) {
    if (o = k(o.times(h), d, 1), u = c.plus(B(o, new F(s), d, 1)), ee(u.d).slice(0, d) === ee(c.d).slice(0, d))
      if (c = c.times(2), i !== 0 && (c = c.plus(Ze(F, d + 2, b).times(i + ""))), c = B(c, new F(g), d, 1), r == null)
        if (We(c.d, d - D, y, a))
          F.precision = d += D, u = o = N = B(p.minus(1), p.plus(1), d, 1), h = k(N.times(N), d, 1), s = a = 1;
        else
          return k(c, F.precision = b, y, P = !0);
      else
        return F.precision = b, c;
    c = u, s += 2;
  }
}
function Kt(e) {
  return String(e.s * e.s / 0);
}
function Je(e, r) {
  var t, n, s;
  for ((t = r.indexOf(".")) > -1 && (r = r.replace(".", "")), (n = r.search(/e/i)) > 0 ? (t < 0 && (t = n), t += +r.slice(n + 1), r = r.substring(0, n)) : t < 0 && (t = r.length), n = 0; r.charCodeAt(n) === 48; n++) ;
  for (s = r.length; r.charCodeAt(s - 1) === 48; --s) ;
  if (r = r.slice(n, s), r) {
    if (s -= n, e.e = t = t - n - 1, e.d = [], n = (t + 1) % E, t < 0 && (n += E), n < s) {
      for (n && e.d.push(+r.slice(0, n)), s -= E; n < s; ) e.d.push(+r.slice(n, n += E));
      r = r.slice(n), n = E - r.length;
    } else
      n -= s;
    for (; n--; ) r += "0";
    e.d.push(+r), P && (e.e > e.constructor.maxE ? (e.d = null, e.e = NaN) : e.e < e.constructor.minE && (e.e = 0, e.d = [0]));
  } else
    e.e = 0, e.d = [0];
  return e;
}
function Pr(e, r) {
  var t, n, s, i, o, a, c, u, d;
  if (r.indexOf("_") > -1) {
    if (r = r.replace(/(\d)_(?=\d)/g, "$1"), Xt.test(r)) return Je(e, r);
  } else if (r === "Infinity" || r === "NaN")
    return +r || (e.s = NaN), e.e = NaN, e.d = null, e;
  if (Ar.test(r))
    t = 16, r = r.toLowerCase();
  else if (Fr.test(r))
    t = 2;
  else if (kr.test(r))
    t = 8;
  else
    throw Error(Fe + r);
  for (i = r.search(/p/i), i > 0 ? (c = +r.slice(i + 1), r = r.substring(2, i)) : r = r.slice(2), i = r.indexOf("."), o = i >= 0, n = e.constructor, o && (r = r.replace(".", ""), a = r.length, i = a - i, s = zt(n, new n(t), i, i * 2)), u = Ue(r, t, fe), d = u.length - 1, i = d; u[i] === 0; --i) u.pop();
  return i < 0 ? new n(e.s * 0) : (e.e = rt(u, d), e.d = u, P = !1, o && (e = B(e, s, a * 4)), c && (e = e.times(Math.abs(c) < 54 ? z(2, c) : l.pow(2, c))), P = !0, e);
}
function Or(e, r) {
  var t, n = r.d.length;
  if (n < 3)
    return r.isZero() ? r : Ye(e, 2, r, r);
  t = 1.4 * Math.sqrt(n), t = t > 16 ? 16 : t | 0, r = r.times(1 / nt(5, t)), r = Ye(e, 2, r, r);
  for (var s, i = new e(5), o = new e(16), a = new e(20); t--; )
    s = r.times(r), r = r.times(i.plus(s.times(o.times(s).minus(a))));
  return r;
}
function Ye(e, r, t, n, s) {
  var i, o, a, c, u = e.precision, d = Math.ceil(u / E);
  for (P = !1, c = t.times(t), a = new e(n); ; ) {
    if (o = B(a.times(c), new e(r++ * r++), u, 1), a = s ? n.plus(o) : n.minus(o), n = B(o.times(c), new e(r++ * r++), u, 1), o = a.plus(n), o.d[d] !== void 0) {
      for (i = d; o.d[i] === a.d[i] && i--; ) ;
      if (i == -1) break;
    }
    i = a, a = n, n = o, o = i;
  }
  return P = !0, o.d.length = d + 1, o;
}
function nt(e, r) {
  for (var t = e; --r; ) t *= e;
  return t;
}
function er(e, r) {
  var t, n = r.s < 0, s = he(e, e.precision, 1), i = s.times(0.5);
  if (r = r.abs(), r.lte(i))
    return ye = n ? 4 : 1, r;
  if (t = r.divToInt(s), t.isZero())
    ye = n ? 3 : 2;
  else {
    if (r = r.minus(t.times(s)), r.lte(i))
      return ye = Tt(t) ? n ? 2 : 3 : n ? 4 : 1, r;
    ye = Tt(t) ? n ? 1 : 4 : n ? 3 : 2;
  }
  return r.minus(s).abs();
}
function Mt(e, r, t, n) {
  var s, i, o, a, c, u, d, p, h, g = e.constructor, D = t !== void 0;
  if (D ? (ie(t, 1, ke), n === void 0 ? n = g.rounding : ie(n, 0, 8)) : (t = g.precision, n = g.rounding), !e.isFinite())
    d = Kt(e);
  else {
    for (d = me(e), o = d.indexOf("."), D ? (s = 2, r == 16 ? t = t * 4 - 3 : r == 8 && (t = t * 3 - 2)) : s = r, o >= 0 && (d = d.replace(".", ""), h = new g(1), h.e = d.length - o, h.d = Ue(me(h), 10, s), h.e = h.d.length), p = Ue(d, 10, s), i = c = p.length; p[--c] == 0; ) p.pop();
    if (!p[0])
      d = D ? "0p+0" : "0";
    else {
      if (o < 0 ? i-- : (e = new g(e), e.d = p, e.e = i, e = B(e, h, t, n, 0, s), p = e.d, i = e.e, u = Jt), o = p[t], a = s / 2, u = u || p[t + 1] !== void 0, u = n < 4 ? (o !== void 0 || u) && (n === 0 || n === (e.s < 0 ? 3 : 2)) : o > a || o === a && (n === 4 || u || n === 6 && p[t - 1] & 1 || n === (e.s < 0 ? 8 : 7)), p.length = t, u)
        for (; ++p[--t] > s - 1; )
          p[t] = 0, t || (++i, p.unshift(1));
      for (c = p.length; !p[c - 1]; --c) ;
      for (o = 0, d = ""; o < c; o++) d += ft.charAt(p[o]);
      if (D) {
        if (c > 1)
          if (r == 16 || r == 8) {
            for (o = r == 16 ? 4 : 3, --c; c % o; c++) d += "0";
            for (p = Ue(d, s, r), c = p.length; !p[c - 1]; --c) ;
            for (o = 1, d = "1."; o < c; o++) d += ft.charAt(p[o]);
          } else
            d = d.charAt(0) + "." + d.slice(1);
        d = d + (i < 0 ? "p" : "p+") + i;
      } else if (i < 0) {
        for (; ++i; ) d = "0" + d;
        d = "0." + d;
      } else if (++i > c) for (i -= c; i--; ) d += "0";
      else i < c && (d = d.slice(0, i) + "." + d.slice(i));
    }
    d = (r == 16 ? "0x" : r == 2 ? "0b" : r == 8 ? "0o" : "") + d;
  }
  return e.s < 0 ? "-" + d : d;
}
function Ct(e, r) {
  if (e.length > r)
    return e.length = r, !0;
}
function Tr(e) {
  return new this(e).abs();
}
function Cr(e) {
  return new this(e).acos();
}
function Yr(e) {
  return new this(e).acosh();
}
function _r(e, r) {
  return new this(e).plus(r);
}
function Lr(e) {
  return new this(e).asin();
}
function Sr(e) {
  return new this(e).asinh();
}
function Hr(e) {
  return new this(e).atan();
}
function qr(e) {
  return new this(e).atanh();
}
function Br(e, r) {
  e = new this(e), r = new this(r);
  var t, n = this.precision, s = this.rounding, i = n + 4;
  return !e.s || !r.s ? t = new this(NaN) : !e.d && !r.d ? (t = he(this, i, 1).times(r.s > 0 ? 0.25 : 0.75), t.s = e.s) : !r.d || e.isZero() ? (t = r.s < 0 ? he(this, n, s) : new this(0), t.s = e.s) : !e.d || r.isZero() ? (t = he(this, i, 1).times(0.5), t.s = e.s) : r.s < 0 ? (this.precision = i, this.rounding = 1, t = this.atan(B(e, r, i, 1)), r = he(this, i, 1), this.precision = n, this.rounding = s, t = e.s < 0 ? t.minus(r) : t.plus(r)) : t = this.atan(B(e, r, i, 1)), t;
}
function Wr(e) {
  return new this(e).cbrt();
}
function vr(e) {
  return k(e = new this(e), e.e + 1, 2);
}
function Rr(e, r, t) {
  return new this(e).clamp(r, t);
}
function Ur(e) {
  if (!e || typeof e != "object") throw Error(tt + "Object expected");
  var r, t, n, s = e.defaults === !0, i = [
    "precision",
    1,
    ke,
    "rounding",
    0,
    8,
    "toExpNeg",
    -Te,
    0,
    "toExpPos",
    0,
    Te,
    "maxE",
    0,
    Te,
    "minE",
    -Te,
    0,
    "modulo",
    0,
    9
  ];
  for (r = 0; r < i.length; r += 3)
    if (t = i[r], s && (this[t] = dt[t]), (n = e[t]) !== void 0)
      if (re(n) === n && n >= i[r + 1] && n <= i[r + 2]) this[t] = n;
      else throw Error(Fe + t + ": " + n);
  if (t = "crypto", s && (this[t] = dt[t]), (n = e[t]) !== void 0)
    if (n === !0 || n === !1 || n === 0 || n === 1)
      if (n)
        if (typeof crypto < "u" && crypto && (crypto.getRandomValues || crypto.randomBytes))
          this[t] = !0;
        else
          throw Error(jt);
      else
        this[t] = !1;
    else
      throw Error(Fe + t + ": " + n);
  return this;
}
function Jr(e) {
  return new this(e).cos();
}
function $r(e) {
  return new this(e).cosh();
}
function tr(e) {
  var r, t, n;
  function s(i) {
    var o, a, c, u = this;
    if (!(u instanceof s)) return new s(i);
    if (u.constructor = s, Yt(i)) {
      u.s = i.s, P ? !i.d || i.e > s.maxE ? (u.e = NaN, u.d = null) : i.e < s.minE ? (u.e = 0, u.d = [0]) : (u.e = i.e, u.d = i.d.slice()) : (u.e = i.e, u.d = i.d ? i.d.slice() : i.d);
      return;
    }
    if (c = typeof i, c === "number") {
      if (i === 0) {
        u.s = 1 / i < 0 ? -1 : 1, u.e = 0, u.d = [0];
        return;
      }
      if (i < 0 ? (i = -i, u.s = -1) : u.s = 1, i === ~~i && i < 1e7) {
        for (o = 0, a = i; a >= 10; a /= 10) o++;
        P ? o > s.maxE ? (u.e = NaN, u.d = null) : o < s.minE ? (u.e = 0, u.d = [0]) : (u.e = o, u.d = [i]) : (u.e = o, u.d = [i]);
        return;
      }
      if (i * 0 !== 0) {
        i || (u.s = NaN), u.e = NaN, u.d = null;
        return;
      }
      return Je(u, i.toString());
    }
    if (c === "string")
      return (a = i.charCodeAt(0)) === 45 ? (i = i.slice(1), u.s = -1) : (a === 43 && (i = i.slice(1)), u.s = 1), Xt.test(i) ? Je(u, i) : Pr(u, i);
    if (c === "bigint")
      return i < 0 ? (i = -i, u.s = -1) : u.s = 1, Je(u, i.toString());
    throw Error(Fe + i);
  }
  if (s.prototype = m, s.ROUND_UP = 0, s.ROUND_DOWN = 1, s.ROUND_CEIL = 2, s.ROUND_FLOOR = 3, s.ROUND_HALF_UP = 4, s.ROUND_HALF_DOWN = 5, s.ROUND_HALF_EVEN = 6, s.ROUND_HALF_CEIL = 7, s.ROUND_HALF_FLOOR = 8, s.EUCLID = 9, s.config = s.set = Ur, s.clone = tr, s.isDecimal = Yt, s.abs = Tr, s.acos = Cr, s.acosh = Yr, s.add = _r, s.asin = Lr, s.asinh = Sr, s.atan = Hr, s.atanh = qr, s.atan2 = Br, s.cbrt = Wr, s.ceil = vr, s.clamp = Rr, s.cos = Jr, s.cosh = $r, s.div = jr, s.exp = Qr, s.floor = Xr, s.hypot = Zr, s.ln = zr, s.log = Gr, s.log10 = en, s.log2 = Kr, s.max = tn, s.min = rn, s.mod = nn, s.mul = sn, s.pow = on, s.random = an, s.round = un, s.sign = ln, s.sin = cn, s.sinh = fn, s.sqrt = dn, s.sub = pn, s.sum = hn, s.tan = wn, s.tanh = mn, s.trunc = yn, e === void 0 && (e = {}), e && e.defaults !== !0)
    for (n = ["precision", "rounding", "toExpNeg", "toExpPos", "maxE", "minE", "modulo", "crypto"], r = 0; r < n.length; ) e.hasOwnProperty(t = n[r++]) || (e[t] = this[t]);
  return s.config(e), s;
}
function jr(e, r) {
  return new this(e).div(r);
}
function Qr(e) {
  return new this(e).exp();
}
function Xr(e) {
  return k(e = new this(e), e.e + 1, 3);
}
function Zr() {
  var e, r, t = new this(0);
  for (P = !1, e = 0; e < arguments.length; )
    if (r = new this(arguments[e++]), r.d)
      t.d && (t = t.plus(r.times(r)));
    else {
      if (r.s)
        return P = !0, new this(1 / 0);
      t = r;
    }
  return P = !0, t.sqrt();
}
function Yt(e) {
  return e instanceof l || e && e.toStringTag === Qt || !1;
}
function zr(e) {
  return new this(e).ln();
}
function Gr(e, r) {
  return new this(e).log(r);
}
function Kr(e) {
  return new this(e).log(2);
}
function en(e) {
  return new this(e).log(10);
}
function tn() {
  return Gt(this, arguments, -1);
}
function rn() {
  return Gt(this, arguments, 1);
}
function nn(e, r) {
  return new this(e).mod(r);
}
function sn(e, r) {
  return new this(e).mul(r);
}
function on(e, r) {
  return new this(e).pow(r);
}
function an(e) {
  var r, t, n, s, i = 0, o = new this(1), a = [];
  if (e === void 0 ? e = this.precision : ie(e, 1, ke), n = Math.ceil(e / E), this.crypto)
    if (crypto.getRandomValues)
      for (r = crypto.getRandomValues(new Uint32Array(n)); i < n; )
        s = r[i], s >= 429e7 ? r[i] = crypto.getRandomValues(new Uint32Array(1))[0] : a[i++] = s % 1e7;
    else if (crypto.randomBytes) {
      for (r = crypto.randomBytes(n *= 4); i < n; )
        s = r[i] + (r[i + 1] << 8) + (r[i + 2] << 16) + ((r[i + 3] & 127) << 24), s >= 214e7 ? crypto.randomBytes(4).copy(r, i) : (a.push(s % 1e7), i += 4);
      i = n / 4;
    } else
      throw Error(jt);
  else for (; i < n; ) a[i++] = Math.random() * 1e7 | 0;
  for (n = a[--i], e %= E, n && e && (s = z(10, E - e), a[i] = (n / s | 0) * s); a[i] === 0; i--) a.pop();
  if (i < 0)
    t = 0, a = [0];
  else {
    for (t = -1; a[0] === 0; t -= E) a.shift();
    for (n = 1, s = a[0]; s >= 10; s /= 10) n++;
    n < E && (t -= E - n);
  }
  return o.e = t, o.d = a, o;
}
function un(e) {
  return k(e = new this(e), e.e + 1, this.rounding);
}
function ln(e) {
  return e = new this(e), e.d ? e.d[0] ? e.s : 0 * e.s : e.s || NaN;
}
function cn(e) {
  return new this(e).sin();
}
function fn(e) {
  return new this(e).sinh();
}
function dn(e) {
  return new this(e).sqrt();
}
function pn(e, r) {
  return new this(e).sub(r);
}
function hn() {
  var e = 0, r = arguments, t = new this(r[e]);
  for (P = !1; t.s && ++e < r.length; ) t = t.plus(r[e]);
  return P = !0, k(t, this.precision, this.rounding);
}
function wn(e) {
  return new this(e).tan();
}
function mn(e) {
  return new this(e).tanh();
}
function yn(e) {
  return k(e = new this(e), e.e + 1, 1);
}
m[Symbol.for("nodejs.util.inspect.custom")] = m.toString;
m[Symbol.toStringTag] = "Decimal";
var l = m.constructor = tr(dt);
Qe = new l(Qe);
Xe = new l(Xe);
const qe = (e) => {
  if (!e.isValid)
    return [];
  return r(e.root, ne.All);
  function r(t, n, s) {
    var i, o, a, c;
    if (t.type === X.Operator && t.term === "INDEX") {
      if (((i = t.children) == null ? void 0 : i.length) !== 2)
        return [];
      if (t.children[1].type === X.Operator && t.children[1].term === "ROW")
        return r(t.children[0], ne.CurrentRow);
      if (t.children[1].type === X.Operand) {
        const u = +t.children[1].term;
        return isNaN(u) ? [] : r(t.children[0], ne.SpecificIdx, u - 1);
      }
      if (t.children[1].type === X.FieldById && ((o = t.children[1].children) == null ? void 0 : o.length) === 1) {
        const u = [];
        return u.push(...r(t.children[0], ne.All)), u.push(...r(t.children[1], ne.All)), u;
      }
      return r(t.children[0], ne.All);
    } else if (t.type === X.FieldById || t.type === X.Operator && t.term === "FIELD") {
      if (((a = t.children) == null ? void 0 : a.length) !== 1)
        return [];
      if (t.children[0].type === X.Operand) {
        const u = +t.children[0].term;
        return isNaN(u) ? [] : [{ fieldId: u, type: n, index: s }];
      }
      return [];
    } else return t.type === X.Operator && t.term === "ROW" ? [{ type: ne.CurrentRow }] : ((c = t.children) == null ? void 0 : c.reduce((u, d) => {
      const p = r(d, n, s);
      return u = u.concat(p), u;
    }, [])) ?? [];
  }
}, O = (e) => {
  var r, t;
  return e ? e.type === X.FieldById && ((r = e.children) == null ? void 0 : r.length) === 1 ? [+e.children[0].term] : ((t = e.children) == null ? void 0 : t.reduce((n, s) => n.concat(O(s)), [])) ?? [] : [];
}, at = (e, r, t = 1) => {
  const n = [];
  if (t > 0)
    for (let i = e; i < r; i += t)
      n.push(i);
  else
    for (let i = e; i > r; i += t)
      n.push(i);
  return n;
}, ce = (e, r) => {
  if (!(e != null && e.length))
    return !1;
  for (let t = 0; t < e.length; t++)
    if (r(e[t], t))
      return !0;
  return !1;
}, rr = 6048e5, gn = 864e5, bn = 6e4, nr = 36e5, Nn = 1e3, _t = Symbol.for("constructDateFrom");
function j(e, r) {
  return typeof e == "function" ? e(r) : e && typeof e == "object" && _t in e ? e[_t](r) : e instanceof Date ? new e.constructor(r) : new Date(r);
}
function Z(e, r) {
  return j(r || e, e);
}
function st(e, r, t) {
  const n = Z(e, t == null ? void 0 : t.in);
  return isNaN(r) ? j((t == null ? void 0 : t.in) || e, NaN) : (r && n.setDate(n.getDate() + r), n);
}
function Be(e, r, t) {
  const n = Z(e, t == null ? void 0 : t.in);
  if (isNaN(r)) return j(e, NaN);
  if (!r)
    return n;
  const s = n.getDate(), i = j(e, n.getTime());
  i.setMonth(n.getMonth() + r + 1, 0);
  const o = i.getDate();
  return s >= o ? i : (n.setFullYear(
    i.getFullYear(),
    i.getMonth(),
    s
  ), n);
}
function Mn(e, r, t) {
  return j(e, +Z(e) + r);
}
function In(e, r, t) {
  return Mn(e, r * nr);
}
let Dn = {};
function Re() {
  return Dn;
}
function Ae(e, r) {
  var a, c, u, d;
  const t = Re(), n = (r == null ? void 0 : r.weekStartsOn) ?? ((c = (a = r == null ? void 0 : r.locale) == null ? void 0 : a.options) == null ? void 0 : c.weekStartsOn) ?? t.weekStartsOn ?? ((d = (u = t.locale) == null ? void 0 : u.options) == null ? void 0 : d.weekStartsOn) ?? 0, s = Z(e, r == null ? void 0 : r.in), i = s.getDay(), o = (i < n ? 7 : 0) + i - n;
  return s.setDate(s.getDate() - o), s.setHours(0, 0, 0, 0), s;
}
function _e(e, r) {
  return Ae(e, { ...r, weekStartsOn: 1 });
}
function Fn(e, r) {
  const t = Z(e, r == null ? void 0 : r.in), n = t.getFullYear(), s = j(t, 0);
  s.setFullYear(n + 1, 0, 4), s.setHours(0, 0, 0, 0);
  const i = _e(s), o = j(t, 0);
  o.setFullYear(n, 0, 4), o.setHours(0, 0, 0, 0);
  const a = _e(o);
  return t.getTime() >= i.getTime() ? n + 1 : t.getTime() >= a.getTime() ? n : n - 1;
}
function ze(e) {
  const r = Z(e), t = new Date(
    Date.UTC(
      r.getFullYear(),
      r.getMonth(),
      r.getDate(),
      r.getHours(),
      r.getMinutes(),
      r.getSeconds(),
      r.getMilliseconds()
    )
  );
  return t.setUTCFullYear(r.getFullYear()), +e - +t;
}
function it(e, ...r) {
  const t = j.bind(
    null,
    r.find((n) => typeof n == "object")
  );
  return r.map(t);
}
function Ge(e, r) {
  const t = Z(e, r == null ? void 0 : r.in);
  return t.setHours(0, 0, 0, 0), t;
}
function It(e, r, t) {
  const [n, s] = it(
    t == null ? void 0 : t.in,
    e,
    r
  ), i = Ge(n), o = Ge(s), a = +i - ze(i), c = +o - ze(o);
  return Math.round((a - c) / gn);
}
function An(e, r) {
  const t = Fn(e, r), n = j(e, 0);
  return n.setFullYear(t, 0, 4), n.setHours(0, 0, 0, 0), _e(n);
}
function Lt(e, r, t) {
  return Be(e, r * 12, t);
}
function kn(e, r, t) {
  const [n, s] = it(
    t == null ? void 0 : t.in,
    e,
    r
  );
  return +Ge(n) == +Ge(s);
}
function xn(e) {
  return e instanceof Date || typeof e == "object" && Object.prototype.toString.call(e) === "[object Date]";
}
function Vn(e) {
  return !(!xn(e) && typeof e != "number" || isNaN(+Z(e)));
}
function En(e, r, t) {
  const [n, s] = it(
    t == null ? void 0 : t.in,
    e,
    r
  ), i = n.getFullYear() - s.getFullYear(), o = n.getMonth() - s.getMonth();
  return i * 12 + o;
}
function Pn(e, r, t) {
  const [n, s] = it(
    t == null ? void 0 : t.in,
    e,
    r
  );
  return n.getFullYear() - s.getFullYear();
}
const On = {
  lessThanXSeconds: {
    one: "less than a second",
    other: "less than {{count}} seconds"
  },
  xSeconds: {
    one: "1 second",
    other: "{{count}} seconds"
  },
  halfAMinute: "half a minute",
  lessThanXMinutes: {
    one: "less than a minute",
    other: "less than {{count}} minutes"
  },
  xMinutes: {
    one: "1 minute",
    other: "{{count}} minutes"
  },
  aboutXHours: {
    one: "about 1 hour",
    other: "about {{count}} hours"
  },
  xHours: {
    one: "1 hour",
    other: "{{count}} hours"
  },
  xDays: {
    one: "1 day",
    other: "{{count}} days"
  },
  aboutXWeeks: {
    one: "about 1 week",
    other: "about {{count}} weeks"
  },
  xWeeks: {
    one: "1 week",
    other: "{{count}} weeks"
  },
  aboutXMonths: {
    one: "about 1 month",
    other: "about {{count}} months"
  },
  xMonths: {
    one: "1 month",
    other: "{{count}} months"
  },
  aboutXYears: {
    one: "about 1 year",
    other: "about {{count}} years"
  },
  xYears: {
    one: "1 year",
    other: "{{count}} years"
  },
  overXYears: {
    one: "over 1 year",
    other: "over {{count}} years"
  },
  almostXYears: {
    one: "almost 1 year",
    other: "almost {{count}} years"
  }
}, Tn = (e, r, t) => {
  let n;
  const s = On[e];
  return typeof s == "string" ? n = s : r === 1 ? n = s.one : n = s.other.replace("{{count}}", r.toString()), t != null && t.addSuffix ? t.comparison && t.comparison > 0 ? "in " + n : n + " ago" : n;
};
function ut(e) {
  return (r = {}) => {
    const t = r.width ? String(r.width) : e.defaultWidth;
    return e.formats[t] || e.formats[e.defaultWidth];
  };
}
const Cn = {
  full: "EEEE, MMMM do, y",
  long: "MMMM do, y",
  medium: "MMM d, y",
  short: "MM/dd/yyyy"
}, Yn = {
  full: "h:mm:ss a zzzz",
  long: "h:mm:ss a z",
  medium: "h:mm:ss a",
  short: "h:mm a"
}, _n = {
  full: "{{date}} 'at' {{time}}",
  long: "{{date}} 'at' {{time}}",
  medium: "{{date}}, {{time}}",
  short: "{{date}}, {{time}}"
}, Ln = {
  date: ut({
    formats: Cn,
    defaultWidth: "full"
  }),
  time: ut({
    formats: Yn,
    defaultWidth: "full"
  }),
  dateTime: ut({
    formats: _n,
    defaultWidth: "full"
  })
}, Sn = {
  lastWeek: "'last' eeee 'at' p",
  yesterday: "'yesterday at' p",
  today: "'today at' p",
  tomorrow: "'tomorrow at' p",
  nextWeek: "eeee 'at' p",
  other: "P"
}, Hn = (e, r, t, n) => Sn[e];
function Le(e) {
  return (r, t) => {
    const n = t != null && t.context ? String(t.context) : "standalone";
    let s;
    if (n === "formatting" && e.formattingValues) {
      const o = e.defaultFormattingWidth || e.defaultWidth, a = t != null && t.width ? String(t.width) : o;
      s = e.formattingValues[a] || e.formattingValues[o];
    } else {
      const o = e.defaultWidth, a = t != null && t.width ? String(t.width) : e.defaultWidth;
      s = e.values[a] || e.values[o];
    }
    const i = e.argumentCallback ? e.argumentCallback(r) : r;
    return s[i];
  };
}
const qn = {
  narrow: ["B", "A"],
  abbreviated: ["BC", "AD"],
  wide: ["Before Christ", "Anno Domini"]
}, Bn = {
  narrow: ["1", "2", "3", "4"],
  abbreviated: ["Q1", "Q2", "Q3", "Q4"],
  wide: ["1st quarter", "2nd quarter", "3rd quarter", "4th quarter"]
}, Wn = {
  narrow: ["J", "F", "M", "A", "M", "J", "J", "A", "S", "O", "N", "D"],
  abbreviated: [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ],
  wide: [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ]
}, vn = {
  narrow: ["S", "M", "T", "W", "T", "F", "S"],
  short: ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"],
  abbreviated: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"],
  wide: [
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday"
  ]
}, Rn = {
  narrow: {
    am: "a",
    pm: "p",
    midnight: "mi",
    noon: "n",
    morning: "morning",
    afternoon: "afternoon",
    evening: "evening",
    night: "night"
  },
  abbreviated: {
    am: "AM",
    pm: "PM",
    midnight: "midnight",
    noon: "noon",
    morning: "morning",
    afternoon: "afternoon",
    evening: "evening",
    night: "night"
  },
  wide: {
    am: "a.m.",
    pm: "p.m.",
    midnight: "midnight",
    noon: "noon",
    morning: "morning",
    afternoon: "afternoon",
    evening: "evening",
    night: "night"
  }
}, Un = {
  narrow: {
    am: "a",
    pm: "p",
    midnight: "mi",
    noon: "n",
    morning: "in the morning",
    afternoon: "in the afternoon",
    evening: "in the evening",
    night: "at night"
  },
  abbreviated: {
    am: "AM",
    pm: "PM",
    midnight: "midnight",
    noon: "noon",
    morning: "in the morning",
    afternoon: "in the afternoon",
    evening: "in the evening",
    night: "at night"
  },
  wide: {
    am: "a.m.",
    pm: "p.m.",
    midnight: "midnight",
    noon: "noon",
    morning: "in the morning",
    afternoon: "in the afternoon",
    evening: "in the evening",
    night: "at night"
  }
}, Jn = (e, r) => {
  const t = Number(e), n = t % 100;
  if (n > 20 || n < 10)
    switch (n % 10) {
      case 1:
        return t + "st";
      case 2:
        return t + "nd";
      case 3:
        return t + "rd";
    }
  return t + "th";
}, $n = {
  ordinalNumber: Jn,
  era: Le({
    values: qn,
    defaultWidth: "wide"
  }),
  quarter: Le({
    values: Bn,
    defaultWidth: "wide",
    argumentCallback: (e) => e - 1
  }),
  month: Le({
    values: Wn,
    defaultWidth: "wide"
  }),
  day: Le({
    values: vn,
    defaultWidth: "wide"
  }),
  dayPeriod: Le({
    values: Rn,
    defaultWidth: "wide",
    formattingValues: Un,
    defaultFormattingWidth: "wide"
  })
};
function Se(e) {
  return (r, t = {}) => {
    const n = t.width, s = n && e.matchPatterns[n] || e.matchPatterns[e.defaultMatchWidth], i = r.match(s);
    if (!i)
      return null;
    const o = i[0], a = n && e.parsePatterns[n] || e.parsePatterns[e.defaultParseWidth], c = Array.isArray(a) ? Qn(a, (p) => p.test(o)) : (
      // [TODO] -- I challenge you to fix the type
      jn(a, (p) => p.test(o))
    );
    let u;
    u = e.valueCallback ? e.valueCallback(c) : c, u = t.valueCallback ? (
      // [TODO] -- I challenge you to fix the type
      t.valueCallback(u)
    ) : u;
    const d = r.slice(o.length);
    return { value: u, rest: d };
  };
}
function jn(e, r) {
  for (const t in e)
    if (Object.prototype.hasOwnProperty.call(e, t) && r(e[t]))
      return t;
}
function Qn(e, r) {
  for (let t = 0; t < e.length; t++)
    if (r(e[t]))
      return t;
}
function Xn(e) {
  return (r, t = {}) => {
    const n = r.match(e.matchPattern);
    if (!n) return null;
    const s = n[0], i = r.match(e.parsePattern);
    if (!i) return null;
    let o = e.valueCallback ? e.valueCallback(i[0]) : i[0];
    o = t.valueCallback ? t.valueCallback(o) : o;
    const a = r.slice(s.length);
    return { value: o, rest: a };
  };
}
const Zn = /^(\d+)(th|st|nd|rd)?/i, zn = /\d+/i, Gn = {
  narrow: /^(b|a)/i,
  abbreviated: /^(b\.?\s?c\.?|b\.?\s?c\.?\s?e\.?|a\.?\s?d\.?|c\.?\s?e\.?)/i,
  wide: /^(before christ|before common era|anno domini|common era)/i
}, Kn = {
  any: [/^b/i, /^(a|c)/i]
}, es = {
  narrow: /^[1234]/i,
  abbreviated: /^q[1234]/i,
  wide: /^[1234](th|st|nd|rd)? quarter/i
}, ts = {
  any: [/1/i, /2/i, /3/i, /4/i]
}, rs = {
  narrow: /^[jfmasond]/i,
  abbreviated: /^(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)/i,
  wide: /^(january|february|march|april|may|june|july|august|september|october|november|december)/i
}, ns = {
  narrow: [
    /^j/i,
    /^f/i,
    /^m/i,
    /^a/i,
    /^m/i,
    /^j/i,
    /^j/i,
    /^a/i,
    /^s/i,
    /^o/i,
    /^n/i,
    /^d/i
  ],
  any: [
    /^ja/i,
    /^f/i,
    /^mar/i,
    /^ap/i,
    /^may/i,
    /^jun/i,
    /^jul/i,
    /^au/i,
    /^s/i,
    /^o/i,
    /^n/i,
    /^d/i
  ]
}, ss = {
  narrow: /^[smtwf]/i,
  short: /^(su|mo|tu|we|th|fr|sa)/i,
  abbreviated: /^(sun|mon|tue|wed|thu|fri|sat)/i,
  wide: /^(sunday|monday|tuesday|wednesday|thursday|friday|saturday)/i
}, is = {
  narrow: [/^s/i, /^m/i, /^t/i, /^w/i, /^t/i, /^f/i, /^s/i],
  any: [/^su/i, /^m/i, /^tu/i, /^w/i, /^th/i, /^f/i, /^sa/i]
}, os = {
  narrow: /^(a|p|mi|n|(in the|at) (morning|afternoon|evening|night))/i,
  any: /^([ap]\.?\s?m\.?|midnight|noon|(in the|at) (morning|afternoon|evening|night))/i
}, as = {
  any: {
    am: /^a/i,
    pm: /^p/i,
    midnight: /^mi/i,
    noon: /^no/i,
    morning: /morning/i,
    afternoon: /afternoon/i,
    evening: /evening/i,
    night: /night/i
  }
}, us = {
  ordinalNumber: Xn({
    matchPattern: Zn,
    parsePattern: zn,
    valueCallback: (e) => parseInt(e, 10)
  }),
  era: Se({
    matchPatterns: Gn,
    defaultMatchWidth: "wide",
    parsePatterns: Kn,
    defaultParseWidth: "any"
  }),
  quarter: Se({
    matchPatterns: es,
    defaultMatchWidth: "wide",
    parsePatterns: ts,
    defaultParseWidth: "any",
    valueCallback: (e) => e + 1
  }),
  month: Se({
    matchPatterns: rs,
    defaultMatchWidth: "wide",
    parsePatterns: ns,
    defaultParseWidth: "any"
  }),
  day: Se({
    matchPatterns: ss,
    defaultMatchWidth: "wide",
    parsePatterns: is,
    defaultParseWidth: "any"
  }),
  dayPeriod: Se({
    matchPatterns: os,
    defaultMatchWidth: "any",
    parsePatterns: as,
    defaultParseWidth: "any"
  })
}, ls = {
  code: "en-US",
  formatDistance: Tn,
  formatLong: Ln,
  formatRelative: Hn,
  localize: $n,
  match: us,
  options: {
    weekStartsOn: 0,
    firstWeekContainsDate: 1
  }
};
function cs(e, r) {
  const t = Z(e, r == null ? void 0 : r.in), n = +_e(t) - +An(t);
  return Math.round(n / rr) + 1;
}
function sr(e, r) {
  var d, p, h, g;
  const t = Z(e, r == null ? void 0 : r.in), n = t.getFullYear(), s = Re(), i = (r == null ? void 0 : r.firstWeekContainsDate) ?? ((p = (d = r == null ? void 0 : r.locale) == null ? void 0 : d.options) == null ? void 0 : p.firstWeekContainsDate) ?? s.firstWeekContainsDate ?? ((g = (h = s.locale) == null ? void 0 : h.options) == null ? void 0 : g.firstWeekContainsDate) ?? 1, o = j((r == null ? void 0 : r.in) || e, 0);
  o.setFullYear(n + 1, 0, i), o.setHours(0, 0, 0, 0);
  const a = Ae(o, r), c = j((r == null ? void 0 : r.in) || e, 0);
  c.setFullYear(n, 0, i), c.setHours(0, 0, 0, 0);
  const u = Ae(c, r);
  return +t >= +a ? n + 1 : +t >= +u ? n : n - 1;
}
function fs(e, r) {
  var a, c, u, d;
  const t = Re(), n = (r == null ? void 0 : r.firstWeekContainsDate) ?? ((c = (a = r == null ? void 0 : r.locale) == null ? void 0 : a.options) == null ? void 0 : c.firstWeekContainsDate) ?? t.firstWeekContainsDate ?? ((d = (u = t.locale) == null ? void 0 : u.options) == null ? void 0 : d.firstWeekContainsDate) ?? 1, s = sr(e, r), i = j((r == null ? void 0 : r.in) || e, 0);
  return i.setFullYear(s, 0, n), i.setHours(0, 0, 0, 0), Ae(i, r);
}
function ir(e, r) {
  const t = Z(e, r == null ? void 0 : r.in), n = +Ae(t, r) - +fs(t, r);
  return Math.round(n / rr) + 1;
}
const St = (e, r) => {
  switch (e) {
    case "P":
      return r.date({ width: "short" });
    case "PP":
      return r.date({ width: "medium" });
    case "PPP":
      return r.date({ width: "long" });
    case "PPPP":
    default:
      return r.date({ width: "full" });
  }
}, or = (e, r) => {
  switch (e) {
    case "p":
      return r.time({ width: "short" });
    case "pp":
      return r.time({ width: "medium" });
    case "ppp":
      return r.time({ width: "long" });
    case "pppp":
    default:
      return r.time({ width: "full" });
  }
}, ds = (e, r) => {
  const t = e.match(/(P+)(p+)?/) || [], n = t[1], s = t[2];
  if (!s)
    return St(e, r);
  let i;
  switch (n) {
    case "P":
      i = r.dateTime({ width: "short" });
      break;
    case "PP":
      i = r.dateTime({ width: "medium" });
      break;
    case "PPP":
      i = r.dateTime({ width: "long" });
      break;
    case "PPPP":
    default:
      i = r.dateTime({ width: "full" });
      break;
  }
  return i.replace("{{date}}", St(n, r)).replace("{{time}}", or(s, r));
}, Ht = {
  p: or,
  P: ds
}, ps = /^D+$/, hs = /^Y+$/, ws = ["D", "DD", "YY", "YYYY"];
function ms(e) {
  return ps.test(e);
}
function ys(e) {
  return hs.test(e);
}
function qt(e, r, t) {
  const n = gs(e, r, t);
  if (console.warn(n), ws.includes(e)) throw new RangeError(n);
}
function gs(e, r, t) {
  const n = e[0] === "Y" ? "years" : "days of the month";
  return `Use \`${e.toLowerCase()}\` instead of \`${e}\` (in \`${r}\`) for formatting ${n} to the input \`${t}\`; see: https://github.com/date-fns/date-fns/blob/master/docs/unicodeTokens.md`;
}
function Bt(e, r) {
  const n = Z(e, r == null ? void 0 : r.in).getFullYear();
  return n % 400 === 0 || n % 4 === 0 && n % 100 !== 0;
}
function bs() {
  return Object.assign({}, Re());
}
function Ns(e, r) {
  const t = Z(e, r == null ? void 0 : r.in).getDay();
  return t === 0 ? 7 : t;
}
function Ms(e, r) {
  const t = Is(r) ? new r(0) : j(r, 0);
  return t.setFullYear(e.getFullYear(), e.getMonth(), e.getDate()), t.setHours(
    e.getHours(),
    e.getMinutes(),
    e.getSeconds(),
    e.getMilliseconds()
  ), t;
}
function Is(e) {
  var r;
  return typeof e == "function" && ((r = e.prototype) == null ? void 0 : r.constructor) === e;
}
const Ds = 10;
class ar {
  constructor() {
    f(this, "subPriority", 0);
  }
  validate(r, t) {
    return !0;
  }
}
class Fs extends ar {
  constructor(r, t, n, s, i) {
    super(), this.value = r, this.validateValue = t, this.setValue = n, this.priority = s, i && (this.subPriority = i);
  }
  validate(r, t) {
    return this.validateValue(r, this.value, t);
  }
  set(r, t, n) {
    return this.setValue(r, t, this.value, n);
  }
}
class As extends ar {
  constructor(t, n) {
    super();
    f(this, "priority", Ds);
    f(this, "subPriority", -1);
    this.context = t || ((s) => j(n, s));
  }
  set(t, n) {
    return n.timestampIsSet ? t : j(t, Ms(t, this.context));
  }
}
class S {
  run(r, t, n, s) {
    const i = this.parse(r, t, n, s);
    return i ? {
      setter: new Fs(
        i.value,
        this.validate,
        this.set,
        this.priority,
        this.subPriority
      ),
      rest: i.rest
    } : null;
  }
  validate(r, t, n) {
    return !0;
  }
}
class ks extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 140);
    f(this, "incompatibleTokens", ["R", "u", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      // AD, BC
      case "G":
      case "GG":
      case "GGG":
        return s.era(t, { width: "abbreviated" }) || s.era(t, { width: "narrow" });
      // A, B
      case "GGGGG":
        return s.era(t, { width: "narrow" });
      // Anno Domini, Before Christ
      case "GGGG":
      default:
        return s.era(t, { width: "wide" }) || s.era(t, { width: "abbreviated" }) || s.era(t, { width: "narrow" });
    }
  }
  set(t, n, s) {
    return n.era = s, t.setFullYear(s, 0, 1), t.setHours(0, 0, 0, 0), t;
  }
}
const J = {
  month: /^(1[0-2]|0?\d)/,
  // 0 to 12
  date: /^(3[0-1]|[0-2]?\d)/,
  // 0 to 31
  dayOfYear: /^(36[0-6]|3[0-5]\d|[0-2]?\d?\d)/,
  // 0 to 366
  week: /^(5[0-3]|[0-4]?\d)/,
  // 0 to 53
  hour23h: /^(2[0-3]|[0-1]?\d)/,
  // 0 to 23
  hour24h: /^(2[0-4]|[0-1]?\d)/,
  // 0 to 24
  hour11h: /^(1[0-1]|0?\d)/,
  // 0 to 11
  hour12h: /^(1[0-2]|0?\d)/,
  // 0 to 12
  minute: /^[0-5]?\d/,
  // 0 to 59
  second: /^[0-5]?\d/,
  // 0 to 59
  singleDigit: /^\d/,
  // 0 to 9
  twoDigits: /^\d{1,2}/,
  // 0 to 99
  threeDigits: /^\d{1,3}/,
  // 0 to 999
  fourDigits: /^\d{1,4}/,
  // 0 to 9999
  anyDigitsSigned: /^-?\d+/,
  singleDigitSigned: /^-?\d/,
  // 0 to 9, -0 to -9
  twoDigitsSigned: /^-?\d{1,2}/,
  // 0 to 99, -0 to -99
  threeDigitsSigned: /^-?\d{1,3}/,
  // 0 to 999, -0 to -999
  fourDigitsSigned: /^-?\d{1,4}/
  // 0 to 9999, -0 to -9999
}, de = {
  basicOptionalMinutes: /^([+-])(\d{2})(\d{2})?|Z/,
  basic: /^([+-])(\d{2})(\d{2})|Z/,
  basicOptionalSeconds: /^([+-])(\d{2})(\d{2})((\d{2}))?|Z/,
  extended: /^([+-])(\d{2}):(\d{2})|Z/,
  extendedOptionalSeconds: /^([+-])(\d{2}):(\d{2})(:(\d{2}))?|Z/
};
function $(e, r) {
  return e && {
    value: r(e.value),
    rest: e.rest
  };
}
function R(e, r) {
  const t = r.match(e);
  return t ? {
    value: parseInt(t[0], 10),
    rest: r.slice(t[0].length)
  } : null;
}
function pe(e, r) {
  const t = r.match(e);
  if (!t)
    return null;
  if (t[0] === "Z")
    return {
      value: 0,
      rest: r.slice(1)
    };
  const n = t[1] === "+" ? 1 : -1, s = t[2] ? parseInt(t[2], 10) : 0, i = t[3] ? parseInt(t[3], 10) : 0, o = t[5] ? parseInt(t[5], 10) : 0;
  return {
    value: n * (s * nr + i * bn + o * Nn),
    rest: r.slice(t[0].length)
  };
}
function ur(e) {
  return R(J.anyDigitsSigned, e);
}
function U(e, r) {
  switch (e) {
    case 1:
      return R(J.singleDigit, r);
    case 2:
      return R(J.twoDigits, r);
    case 3:
      return R(J.threeDigits, r);
    case 4:
      return R(J.fourDigits, r);
    default:
      return R(new RegExp("^\\d{1," + e + "}"), r);
  }
}
function Ke(e, r) {
  switch (e) {
    case 1:
      return R(J.singleDigitSigned, r);
    case 2:
      return R(J.twoDigitsSigned, r);
    case 3:
      return R(J.threeDigitsSigned, r);
    case 4:
      return R(J.fourDigitsSigned, r);
    default:
      return R(new RegExp("^-?\\d{1," + e + "}"), r);
  }
}
function Dt(e) {
  switch (e) {
    case "morning":
      return 4;
    case "evening":
      return 17;
    case "pm":
    case "noon":
    case "afternoon":
      return 12;
    case "am":
    case "midnight":
    case "night":
    default:
      return 0;
  }
}
function lr(e, r) {
  const t = r > 0, n = t ? r : 1 - r;
  let s;
  if (n <= 50)
    s = e || 100;
  else {
    const i = n + 50, o = Math.trunc(i / 100) * 100, a = e >= i % 100;
    s = e + o - (a ? 100 : 0);
  }
  return t ? s : 1 - s;
}
function cr(e) {
  return e % 400 === 0 || e % 4 === 0 && e % 100 !== 0;
}
class xs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 130);
    f(this, "incompatibleTokens", ["Y", "R", "u", "w", "I", "i", "e", "c", "t", "T"]);
  }
  parse(t, n, s) {
    const i = (o) => ({
      year: o,
      isTwoDigitYear: n === "yy"
    });
    switch (n) {
      case "y":
        return $(U(4, t), i);
      case "yo":
        return $(
          s.ordinalNumber(t, {
            unit: "year"
          }),
          i
        );
      default:
        return $(U(n.length, t), i);
    }
  }
  validate(t, n) {
    return n.isTwoDigitYear || n.year > 0;
  }
  set(t, n, s) {
    const i = t.getFullYear();
    if (s.isTwoDigitYear) {
      const a = lr(
        s.year,
        i
      );
      return t.setFullYear(a, 0, 1), t.setHours(0, 0, 0, 0), t;
    }
    const o = !("era" in n) || n.era === 1 ? s.year : 1 - s.year;
    return t.setFullYear(o, 0, 1), t.setHours(0, 0, 0, 0), t;
  }
}
class Vs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 130);
    f(this, "incompatibleTokens", [
      "y",
      "R",
      "u",
      "Q",
      "q",
      "M",
      "L",
      "I",
      "d",
      "D",
      "i",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    const i = (o) => ({
      year: o,
      isTwoDigitYear: n === "YY"
    });
    switch (n) {
      case "Y":
        return $(U(4, t), i);
      case "Yo":
        return $(
          s.ordinalNumber(t, {
            unit: "year"
          }),
          i
        );
      default:
        return $(U(n.length, t), i);
    }
  }
  validate(t, n) {
    return n.isTwoDigitYear || n.year > 0;
  }
  set(t, n, s, i) {
    const o = sr(t, i);
    if (s.isTwoDigitYear) {
      const c = lr(
        s.year,
        o
      );
      return t.setFullYear(
        c,
        0,
        i.firstWeekContainsDate
      ), t.setHours(0, 0, 0, 0), Ae(t, i);
    }
    const a = !("era" in n) || n.era === 1 ? s.year : 1 - s.year;
    return t.setFullYear(a, 0, i.firstWeekContainsDate), t.setHours(0, 0, 0, 0), Ae(t, i);
  }
}
class Es extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 130);
    f(this, "incompatibleTokens", [
      "G",
      "y",
      "Y",
      "u",
      "Q",
      "q",
      "M",
      "L",
      "w",
      "d",
      "D",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n) {
    return Ke(n === "R" ? 4 : n.length, t);
  }
  set(t, n, s) {
    const i = j(t, 0);
    return i.setFullYear(s, 0, 4), i.setHours(0, 0, 0, 0), _e(i);
  }
}
class Ps extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 130);
    f(this, "incompatibleTokens", ["G", "y", "Y", "R", "w", "I", "i", "e", "c", "t", "T"]);
  }
  parse(t, n) {
    return Ke(n === "u" ? 4 : n.length, t);
  }
  set(t, n, s) {
    return t.setFullYear(s, 0, 1), t.setHours(0, 0, 0, 0), t;
  }
}
class Os extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 120);
    f(this, "incompatibleTokens", [
      "Y",
      "R",
      "q",
      "M",
      "L",
      "w",
      "I",
      "d",
      "D",
      "i",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    switch (n) {
      // 1, 2, 3, 4
      case "Q":
      case "QQ":
        return U(n.length, t);
      // 1st, 2nd, 3rd, 4th
      case "Qo":
        return s.ordinalNumber(t, { unit: "quarter" });
      // Q1, Q2, Q3, Q4
      case "QQQ":
        return s.quarter(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.quarter(t, {
          width: "narrow",
          context: "formatting"
        });
      // 1, 2, 3, 4 (narrow quarter; could be not numerical)
      case "QQQQQ":
        return s.quarter(t, {
          width: "narrow",
          context: "formatting"
        });
      // 1st quarter, 2nd quarter, ...
      case "QQQQ":
      default:
        return s.quarter(t, {
          width: "wide",
          context: "formatting"
        }) || s.quarter(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.quarter(t, {
          width: "narrow",
          context: "formatting"
        });
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 4;
  }
  set(t, n, s) {
    return t.setMonth((s - 1) * 3, 1), t.setHours(0, 0, 0, 0), t;
  }
}
class Ts extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 120);
    f(this, "incompatibleTokens", [
      "Y",
      "R",
      "Q",
      "M",
      "L",
      "w",
      "I",
      "d",
      "D",
      "i",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    switch (n) {
      // 1, 2, 3, 4
      case "q":
      case "qq":
        return U(n.length, t);
      // 1st, 2nd, 3rd, 4th
      case "qo":
        return s.ordinalNumber(t, { unit: "quarter" });
      // Q1, Q2, Q3, Q4
      case "qqq":
        return s.quarter(t, {
          width: "abbreviated",
          context: "standalone"
        }) || s.quarter(t, {
          width: "narrow",
          context: "standalone"
        });
      // 1, 2, 3, 4 (narrow quarter; could be not numerical)
      case "qqqqq":
        return s.quarter(t, {
          width: "narrow",
          context: "standalone"
        });
      // 1st quarter, 2nd quarter, ...
      case "qqqq":
      default:
        return s.quarter(t, {
          width: "wide",
          context: "standalone"
        }) || s.quarter(t, {
          width: "abbreviated",
          context: "standalone"
        }) || s.quarter(t, {
          width: "narrow",
          context: "standalone"
        });
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 4;
  }
  set(t, n, s) {
    return t.setMonth((s - 1) * 3, 1), t.setHours(0, 0, 0, 0), t;
  }
}
class Cs extends S {
  constructor() {
    super(...arguments);
    f(this, "incompatibleTokens", [
      "Y",
      "R",
      "q",
      "Q",
      "L",
      "w",
      "I",
      "D",
      "i",
      "e",
      "c",
      "t",
      "T"
    ]);
    f(this, "priority", 110);
  }
  parse(t, n, s) {
    const i = (o) => o - 1;
    switch (n) {
      // 1, 2, ..., 12
      case "M":
        return $(
          R(J.month, t),
          i
        );
      // 01, 02, ..., 12
      case "MM":
        return $(U(2, t), i);
      // 1st, 2nd, ..., 12th
      case "Mo":
        return $(
          s.ordinalNumber(t, {
            unit: "month"
          }),
          i
        );
      // Jan, Feb, ..., Dec
      case "MMM":
        return s.month(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.month(t, { width: "narrow", context: "formatting" });
      // J, F, ..., D
      case "MMMMM":
        return s.month(t, {
          width: "narrow",
          context: "formatting"
        });
      // January, February, ..., December
      case "MMMM":
      default:
        return s.month(t, { width: "wide", context: "formatting" }) || s.month(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.month(t, { width: "narrow", context: "formatting" });
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 11;
  }
  set(t, n, s) {
    return t.setMonth(s, 1), t.setHours(0, 0, 0, 0), t;
  }
}
class Ys extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 110);
    f(this, "incompatibleTokens", [
      "Y",
      "R",
      "q",
      "Q",
      "M",
      "w",
      "I",
      "D",
      "i",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    const i = (o) => o - 1;
    switch (n) {
      // 1, 2, ..., 12
      case "L":
        return $(
          R(J.month, t),
          i
        );
      // 01, 02, ..., 12
      case "LL":
        return $(U(2, t), i);
      // 1st, 2nd, ..., 12th
      case "Lo":
        return $(
          s.ordinalNumber(t, {
            unit: "month"
          }),
          i
        );
      // Jan, Feb, ..., Dec
      case "LLL":
        return s.month(t, {
          width: "abbreviated",
          context: "standalone"
        }) || s.month(t, { width: "narrow", context: "standalone" });
      // J, F, ..., D
      case "LLLLL":
        return s.month(t, {
          width: "narrow",
          context: "standalone"
        });
      // January, February, ..., December
      case "LLLL":
      default:
        return s.month(t, { width: "wide", context: "standalone" }) || s.month(t, {
          width: "abbreviated",
          context: "standalone"
        }) || s.month(t, { width: "narrow", context: "standalone" });
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 11;
  }
  set(t, n, s) {
    return t.setMonth(s, 1), t.setHours(0, 0, 0, 0), t;
  }
}
function _s(e, r, t) {
  const n = Z(e, t == null ? void 0 : t.in), s = ir(n, t) - r;
  return n.setDate(n.getDate() - s * 7), Z(n, t == null ? void 0 : t.in);
}
class Ls extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 100);
    f(this, "incompatibleTokens", [
      "y",
      "R",
      "u",
      "q",
      "Q",
      "M",
      "L",
      "I",
      "d",
      "D",
      "i",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    switch (n) {
      case "w":
        return R(J.week, t);
      case "wo":
        return s.ordinalNumber(t, { unit: "week" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 53;
  }
  set(t, n, s, i) {
    return Ae(_s(t, s, i), i);
  }
}
function Ss(e, r, t) {
  const n = Z(e, t == null ? void 0 : t.in), s = cs(n, t) - r;
  return n.setDate(n.getDate() - s * 7), n;
}
class Hs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 100);
    f(this, "incompatibleTokens", [
      "y",
      "Y",
      "u",
      "q",
      "Q",
      "M",
      "L",
      "w",
      "d",
      "D",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    switch (n) {
      case "I":
        return R(J.week, t);
      case "Io":
        return s.ordinalNumber(t, { unit: "week" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 53;
  }
  set(t, n, s) {
    return _e(Ss(t, s));
  }
}
const qs = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31], Bs = [
  31,
  29,
  31,
  30,
  31,
  30,
  31,
  31,
  30,
  31,
  30,
  31
];
class Ws extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 90);
    f(this, "subPriority", 1);
    f(this, "incompatibleTokens", [
      "Y",
      "R",
      "q",
      "Q",
      "w",
      "I",
      "D",
      "i",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    switch (n) {
      case "d":
        return R(J.date, t);
      case "do":
        return s.ordinalNumber(t, { unit: "date" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    const s = t.getFullYear(), i = cr(s), o = t.getMonth();
    return i ? n >= 1 && n <= Bs[o] : n >= 1 && n <= qs[o];
  }
  set(t, n, s) {
    return t.setDate(s), t.setHours(0, 0, 0, 0), t;
  }
}
class vs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 90);
    f(this, "subpriority", 1);
    f(this, "incompatibleTokens", [
      "Y",
      "R",
      "q",
      "Q",
      "M",
      "L",
      "w",
      "I",
      "d",
      "E",
      "i",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    switch (n) {
      case "D":
      case "DD":
        return R(J.dayOfYear, t);
      case "Do":
        return s.ordinalNumber(t, { unit: "date" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    const s = t.getFullYear();
    return cr(s) ? n >= 1 && n <= 366 : n >= 1 && n <= 365;
  }
  set(t, n, s) {
    return t.setMonth(0, s), t.setHours(0, 0, 0, 0), t;
  }
}
function Ft(e, r, t) {
  var p, h, g, D;
  const n = Re(), s = (t == null ? void 0 : t.weekStartsOn) ?? ((h = (p = t == null ? void 0 : t.locale) == null ? void 0 : p.options) == null ? void 0 : h.weekStartsOn) ?? n.weekStartsOn ?? ((D = (g = n.locale) == null ? void 0 : g.options) == null ? void 0 : D.weekStartsOn) ?? 0, i = Z(e, t == null ? void 0 : t.in), o = i.getDay(), c = (r % 7 + 7) % 7, u = 7 - s, d = r < 0 || r > 6 ? r - (o + u) % 7 : (c + u) % 7 - (o + u) % 7;
  return st(i, d, t);
}
class Rs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 90);
    f(this, "incompatibleTokens", ["D", "i", "e", "c", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      // Tue
      case "E":
      case "EE":
      case "EEE":
        return s.day(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.day(t, { width: "short", context: "formatting" }) || s.day(t, { width: "narrow", context: "formatting" });
      // T
      case "EEEEE":
        return s.day(t, {
          width: "narrow",
          context: "formatting"
        });
      // Tu
      case "EEEEEE":
        return s.day(t, { width: "short", context: "formatting" }) || s.day(t, { width: "narrow", context: "formatting" });
      // Tuesday
      case "EEEE":
      default:
        return s.day(t, { width: "wide", context: "formatting" }) || s.day(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.day(t, { width: "short", context: "formatting" }) || s.day(t, { width: "narrow", context: "formatting" });
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 6;
  }
  set(t, n, s, i) {
    return t = Ft(t, s, i), t.setHours(0, 0, 0, 0), t;
  }
}
class Us extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 90);
    f(this, "incompatibleTokens", [
      "y",
      "R",
      "u",
      "q",
      "Q",
      "M",
      "L",
      "I",
      "d",
      "D",
      "E",
      "i",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s, i) {
    const o = (a) => {
      const c = Math.floor((a - 1) / 7) * 7;
      return (a + i.weekStartsOn + 6) % 7 + c;
    };
    switch (n) {
      // 3
      case "e":
      case "ee":
        return $(U(n.length, t), o);
      // 3rd
      case "eo":
        return $(
          s.ordinalNumber(t, {
            unit: "day"
          }),
          o
        );
      // Tue
      case "eee":
        return s.day(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.day(t, { width: "short", context: "formatting" }) || s.day(t, { width: "narrow", context: "formatting" });
      // T
      case "eeeee":
        return s.day(t, {
          width: "narrow",
          context: "formatting"
        });
      // Tu
      case "eeeeee":
        return s.day(t, { width: "short", context: "formatting" }) || s.day(t, { width: "narrow", context: "formatting" });
      // Tuesday
      case "eeee":
      default:
        return s.day(t, { width: "wide", context: "formatting" }) || s.day(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.day(t, { width: "short", context: "formatting" }) || s.day(t, { width: "narrow", context: "formatting" });
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 6;
  }
  set(t, n, s, i) {
    return t = Ft(t, s, i), t.setHours(0, 0, 0, 0), t;
  }
}
class Js extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 90);
    f(this, "incompatibleTokens", [
      "y",
      "R",
      "u",
      "q",
      "Q",
      "M",
      "L",
      "I",
      "d",
      "D",
      "E",
      "i",
      "e",
      "t",
      "T"
    ]);
  }
  parse(t, n, s, i) {
    const o = (a) => {
      const c = Math.floor((a - 1) / 7) * 7;
      return (a + i.weekStartsOn + 6) % 7 + c;
    };
    switch (n) {
      // 3
      case "c":
      case "cc":
        return $(U(n.length, t), o);
      // 3rd
      case "co":
        return $(
          s.ordinalNumber(t, {
            unit: "day"
          }),
          o
        );
      // Tue
      case "ccc":
        return s.day(t, {
          width: "abbreviated",
          context: "standalone"
        }) || s.day(t, { width: "short", context: "standalone" }) || s.day(t, { width: "narrow", context: "standalone" });
      // T
      case "ccccc":
        return s.day(t, {
          width: "narrow",
          context: "standalone"
        });
      // Tu
      case "cccccc":
        return s.day(t, { width: "short", context: "standalone" }) || s.day(t, { width: "narrow", context: "standalone" });
      // Tuesday
      case "cccc":
      default:
        return s.day(t, { width: "wide", context: "standalone" }) || s.day(t, {
          width: "abbreviated",
          context: "standalone"
        }) || s.day(t, { width: "short", context: "standalone" }) || s.day(t, { width: "narrow", context: "standalone" });
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 6;
  }
  set(t, n, s, i) {
    return t = Ft(t, s, i), t.setHours(0, 0, 0, 0), t;
  }
}
function $s(e, r, t) {
  const n = Z(e, t == null ? void 0 : t.in), s = Ns(n, t), i = r - s;
  return st(n, i, t);
}
class js extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 90);
    f(this, "incompatibleTokens", [
      "y",
      "Y",
      "u",
      "q",
      "Q",
      "M",
      "L",
      "w",
      "d",
      "D",
      "E",
      "e",
      "c",
      "t",
      "T"
    ]);
  }
  parse(t, n, s) {
    const i = (o) => o === 0 ? 7 : o;
    switch (n) {
      // 2
      case "i":
      case "ii":
        return U(n.length, t);
      // 2nd
      case "io":
        return s.ordinalNumber(t, { unit: "day" });
      // Tue
      case "iii":
        return $(
          s.day(t, {
            width: "abbreviated",
            context: "formatting"
          }) || s.day(t, {
            width: "short",
            context: "formatting"
          }) || s.day(t, {
            width: "narrow",
            context: "formatting"
          }),
          i
        );
      // T
      case "iiiii":
        return $(
          s.day(t, {
            width: "narrow",
            context: "formatting"
          }),
          i
        );
      // Tu
      case "iiiiii":
        return $(
          s.day(t, {
            width: "short",
            context: "formatting"
          }) || s.day(t, {
            width: "narrow",
            context: "formatting"
          }),
          i
        );
      // Tuesday
      case "iiii":
      default:
        return $(
          s.day(t, {
            width: "wide",
            context: "formatting"
          }) || s.day(t, {
            width: "abbreviated",
            context: "formatting"
          }) || s.day(t, {
            width: "short",
            context: "formatting"
          }) || s.day(t, {
            width: "narrow",
            context: "formatting"
          }),
          i
        );
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 7;
  }
  set(t, n, s) {
    return t = $s(t, s), t.setHours(0, 0, 0, 0), t;
  }
}
class Qs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 80);
    f(this, "incompatibleTokens", ["b", "B", "H", "k", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "a":
      case "aa":
      case "aaa":
        return s.dayPeriod(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
      case "aaaaa":
        return s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
      case "aaaa":
      default:
        return s.dayPeriod(t, {
          width: "wide",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
    }
  }
  set(t, n, s) {
    return t.setHours(Dt(s), 0, 0, 0), t;
  }
}
class Xs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 80);
    f(this, "incompatibleTokens", ["a", "B", "H", "k", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "b":
      case "bb":
      case "bbb":
        return s.dayPeriod(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
      case "bbbbb":
        return s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
      case "bbbb":
      default:
        return s.dayPeriod(t, {
          width: "wide",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
    }
  }
  set(t, n, s) {
    return t.setHours(Dt(s), 0, 0, 0), t;
  }
}
class Zs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 80);
    f(this, "incompatibleTokens", ["a", "b", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "B":
      case "BB":
      case "BBB":
        return s.dayPeriod(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
      case "BBBBB":
        return s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
      case "BBBB":
      default:
        return s.dayPeriod(t, {
          width: "wide",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "abbreviated",
          context: "formatting"
        }) || s.dayPeriod(t, {
          width: "narrow",
          context: "formatting"
        });
    }
  }
  set(t, n, s) {
    return t.setHours(Dt(s), 0, 0, 0), t;
  }
}
class zs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 70);
    f(this, "incompatibleTokens", ["H", "K", "k", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "h":
        return R(J.hour12h, t);
      case "ho":
        return s.ordinalNumber(t, { unit: "hour" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 12;
  }
  set(t, n, s) {
    const i = t.getHours() >= 12;
    return i && s < 12 ? t.setHours(s + 12, 0, 0, 0) : !i && s === 12 ? t.setHours(0, 0, 0, 0) : t.setHours(s, 0, 0, 0), t;
  }
}
class Gs extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 70);
    f(this, "incompatibleTokens", ["a", "b", "h", "K", "k", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "H":
        return R(J.hour23h, t);
      case "Ho":
        return s.ordinalNumber(t, { unit: "hour" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 23;
  }
  set(t, n, s) {
    return t.setHours(s, 0, 0, 0), t;
  }
}
class Ks extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 70);
    f(this, "incompatibleTokens", ["h", "H", "k", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "K":
        return R(J.hour11h, t);
      case "Ko":
        return s.ordinalNumber(t, { unit: "hour" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 11;
  }
  set(t, n, s) {
    return t.getHours() >= 12 && s < 12 ? t.setHours(s + 12, 0, 0, 0) : t.setHours(s, 0, 0, 0), t;
  }
}
class ei extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 70);
    f(this, "incompatibleTokens", ["a", "b", "h", "H", "K", "t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "k":
        return R(J.hour24h, t);
      case "ko":
        return s.ordinalNumber(t, { unit: "hour" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 1 && n <= 24;
  }
  set(t, n, s) {
    const i = s <= 24 ? s % 24 : s;
    return t.setHours(i, 0, 0, 0), t;
  }
}
class ti extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 60);
    f(this, "incompatibleTokens", ["t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "m":
        return R(J.minute, t);
      case "mo":
        return s.ordinalNumber(t, { unit: "minute" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 59;
  }
  set(t, n, s) {
    return t.setMinutes(s, 0, 0), t;
  }
}
class ri extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 50);
    f(this, "incompatibleTokens", ["t", "T"]);
  }
  parse(t, n, s) {
    switch (n) {
      case "s":
        return R(J.second, t);
      case "so":
        return s.ordinalNumber(t, { unit: "second" });
      default:
        return U(n.length, t);
    }
  }
  validate(t, n) {
    return n >= 0 && n <= 59;
  }
  set(t, n, s) {
    return t.setSeconds(s, 0), t;
  }
}
class ni extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 30);
    f(this, "incompatibleTokens", ["t", "T"]);
  }
  parse(t, n) {
    const s = (i) => Math.trunc(i * Math.pow(10, -n.length + 3));
    return $(U(n.length, t), s);
  }
  set(t, n, s) {
    return t.setMilliseconds(s), t;
  }
}
class si extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 10);
    f(this, "incompatibleTokens", ["t", "T", "x"]);
  }
  parse(t, n) {
    switch (n) {
      case "X":
        return pe(
          de.basicOptionalMinutes,
          t
        );
      case "XX":
        return pe(de.basic, t);
      case "XXXX":
        return pe(
          de.basicOptionalSeconds,
          t
        );
      case "XXXXX":
        return pe(
          de.extendedOptionalSeconds,
          t
        );
      case "XXX":
      default:
        return pe(de.extended, t);
    }
  }
  set(t, n, s) {
    return n.timestampIsSet ? t : j(
      t,
      t.getTime() - ze(t) - s
    );
  }
}
class ii extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 10);
    f(this, "incompatibleTokens", ["t", "T", "X"]);
  }
  parse(t, n) {
    switch (n) {
      case "x":
        return pe(
          de.basicOptionalMinutes,
          t
        );
      case "xx":
        return pe(de.basic, t);
      case "xxxx":
        return pe(
          de.basicOptionalSeconds,
          t
        );
      case "xxxxx":
        return pe(
          de.extendedOptionalSeconds,
          t
        );
      case "xxx":
      default:
        return pe(de.extended, t);
    }
  }
  set(t, n, s) {
    return n.timestampIsSet ? t : j(
      t,
      t.getTime() - ze(t) - s
    );
  }
}
class oi extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 40);
    f(this, "incompatibleTokens", "*");
  }
  parse(t) {
    return ur(t);
  }
  set(t, n, s) {
    return [j(t, s * 1e3), { timestampIsSet: !0 }];
  }
}
class ai extends S {
  constructor() {
    super(...arguments);
    f(this, "priority", 20);
    f(this, "incompatibleTokens", "*");
  }
  parse(t) {
    return ur(t);
  }
  set(t, n, s) {
    return [j(t, s), { timestampIsSet: !0 }];
  }
}
const ui = {
  G: new ks(),
  y: new xs(),
  Y: new Vs(),
  R: new Es(),
  u: new Ps(),
  Q: new Os(),
  q: new Ts(),
  M: new Cs(),
  L: new Ys(),
  w: new Ls(),
  I: new Hs(),
  d: new Ws(),
  D: new vs(),
  E: new Rs(),
  e: new Us(),
  c: new Js(),
  i: new js(),
  a: new Qs(),
  b: new Xs(),
  B: new Zs(),
  h: new zs(),
  H: new Gs(),
  K: new Ks(),
  k: new ei(),
  m: new ti(),
  s: new ri(),
  S: new ni(),
  X: new si(),
  x: new ii(),
  t: new oi(),
  T: new ai()
}, li = /[yYQqMLwIdDecihHKkms]o|(\w)\1*|''|'(''|[^'])+('|$)|./g, ci = /P+p+|P+|p+|''|'(''|[^'])+('|$)|./g, fi = /^'([^]*?)'?$/, di = /''/g, pi = /\S/, hi = /[a-zA-Z]/;
function wi(e, r, t, n) {
  var T, F, y, b;
  const s = () => j(t, NaN), i = bs(), o = i.locale ?? ls, a = i.firstWeekContainsDate ?? ((F = (T = i.locale) == null ? void 0 : T.options) == null ? void 0 : F.firstWeekContainsDate) ?? 1, c = i.weekStartsOn ?? ((b = (y = i.locale) == null ? void 0 : y.options) == null ? void 0 : b.weekStartsOn) ?? 0;
  if (!r)
    return e ? s() : Z(t, n == null ? void 0 : n.in);
  const u = {
    firstWeekContainsDate: a,
    weekStartsOn: c,
    locale: o
  }, d = [new As(n == null ? void 0 : n.in, t)], p = r.match(ci).map((I) => {
    const x = I[0];
    if (x in Ht) {
      const V = Ht[x];
      return V(I, o.formatLong);
    }
    return I;
  }).join("").match(li), h = [];
  for (let I of p) {
    ys(I) && qt(I, r, e), ms(I) && qt(I, r, e);
    const x = I[0], V = ui[x];
    if (V) {
      const { incompatibleTokens: C } = V;
      if (Array.isArray(C)) {
        const H = h.find(
          (q) => C.includes(q.token) || q.token === x
        );
        if (H)
          throw new RangeError(
            `The format string mustn't contain \`${H.fullToken}\` and \`${I}\` at the same time`
          );
      } else if (V.incompatibleTokens === "*" && h.length > 0)
        throw new RangeError(
          `The format string mustn't contain \`${I}\` and any other token at the same time`
        );
      h.push({ token: x, fullToken: I });
      const Y = V.run(
        e,
        I,
        o.match,
        u
      );
      if (!Y)
        return s();
      d.push(Y.setter), e = Y.rest;
    } else {
      if (x.match(hi))
        throw new RangeError(
          "Format string contains an unescaped latin alphabet character `" + x + "`"
        );
      if (I === "''" ? I = "'" : x === "'" && (I = mi(I)), e.indexOf(I) === 0)
        e = e.slice(I.length);
      else
        return s();
    }
  }
  if (e.length > 0 && pi.test(e))
    return s();
  const g = d.map((I) => I.priority).sort((I, x) => x - I).filter((I, x, V) => V.indexOf(I) === x).map(
    (I) => d.filter((x) => x.priority === I).sort((x, V) => V.subPriority - x.subPriority)
  ).map((I) => I[0]);
  let D = Z(t, n == null ? void 0 : n.in);
  if (isNaN(+D)) return s();
  const N = {};
  for (const I of g) {
    if (!I.validate(D, u))
      return s();
    const x = I.set(D, N, u);
    Array.isArray(x) ? (D = x[0], Object.assign(N, x[1])) : D = x;
  }
  return D;
}
function mi(e) {
  return e.match(fi)[1].replace(di, "'");
}
const we = (e, r) => {
  if ([e, r] = fr([e, r], !0), e instanceof Array && r instanceof Array) {
    if (e.length !== r.length)
      return !1;
    for (let s = 0; s < e.length; s++)
      if (!we(e[s], r[s]))
        return !1;
    return !0;
  }
  if (e instanceof Array && !(r instanceof Array))
    return e.length > 0 ? we(e[0], r) : !1;
  if (r instanceof Array && !(e instanceof Array))
    return r.length > 0 ? we(r[0], e) : !1;
  if (e === r)
    return !0;
  if ((typeof e == "number" || e instanceof l) && (typeof r == "number" || r instanceof l))
    return new l(e).eq(new l(r));
  const t = +e, n = +r;
  return !isNaN(t) && !isNaN(n) && t === n;
}, yi = function(e, r) {
  return typeof e == "boolean" && typeof r == "boolean" || typeof e == "string" && typeof r == "string" || e instanceof Array && r instanceof Array || e instanceof Date && r instanceof Date || (typeof e == "number" || e instanceof l) && (typeof r == "number" || r instanceof l);
}, xe = (e, r = !0) => e.trim() ? !se(e).isNaN() : !!r, Wt = (e, r = !1, t = !1, n = !0) => {
  if (e === "")
    e = r ? new l(0) : new l(NaN);
  else if (typeof e == "number" || e instanceof l || n && typeof e == "string" && xe(e))
    try {
      e = new l(e);
    } catch {
      return new l(NaN);
    }
  else !t && typeof e == "string" && (e = e.trim());
  return e;
}, fr = (e, r = !1, t = !1, n = !0) => e.map((s) => s instanceof Array ? s.map(
  (i) => Wt(i, r, t, n)
) : Wt(s, r, t, n)), Ee = (e, r) => ([e, r] = fr([e, r], !0), (typeof e == "number" || e instanceof l) && (typeof r == "number" || r instanceof l) ? new l(e).gt(new l(r)) : e instanceof Array && e.length > 0 && !(r instanceof Array) ? Ee(typeof r == "number" || r instanceof l ? e[0] || 0 : e[0], r) : !(e instanceof Array) && r instanceof Array && r.length > 0 ? Ee(e, typeof e == "number" || e instanceof l ? r[0] || 0 : r[0]) : yi(e, r) ? e > r : !1), et = (e, r) => we(e, r) || Ee(e, r), wt = (e, r) => !et(e, r), mt = (e, r) => !Ee(e, r), ae = (e) => e.trunc(), At = (e, r) => {
  if (e.eq(new l(0)) || r != null && r.eq(new l(0)))
    return new l(0);
  const t = new l(r ?? (e.gt(new l(0)) ? 1 : -1));
  return t.abs().times(new l(e).div(t.abs()).ceil());
}, kt = (e, r) => {
  if (e.eq(new l(0)) || r != null && r.eq(new l(0)))
    return new l(0);
  const t = new l(r ?? (e.gt(new l(0)) ? 1 : -1));
  return t.abs().times(new l(e).div(t.abs()).floor());
}, dr = (e, r) => {
  const t = ae(r ?? new l(0));
  return e.gte(new l(0)) ? At(new l(e), new l(10).pow(new l(t).neg())) : kt(new l(e), new l(10).pow(new l(t).neg()).neg());
}, pr = (e, r) => {
  const t = ae(r ?? new l(0));
  return e.gt(new l(0)) ? kt(new l(e), new l(10).pow(new l(t).neg())) : At(new l(e), new l(10).pow(new l(t).neg()).neg());
}, He = (e, r) => {
  const t = dr(e, r), n = pr(e, r);
  return l.abs(t.minus(new l(e))).lt(l.abs(n.minus(new l(e)))) ? t : n;
}, K = (e) => e == null, hr = new Date(1900, 0, 1), gi = new Date(1900, 1, 28), te = (e) => {
  if (e.isNaN())
    return null;
  const r = new l(e).mod(1), n = new l(e).minus(r).minus(e.gte(new l(60)) ? new l(2) : new l(1)).toNumber(), s = In(st(hr, n), r.mul(new l(24)).toNumber());
  return isNaN(s.valueOf()) ? null : s;
}, v = (e) => {
  if (isNaN(e.valueOf()))
    return new l(NaN);
  const r = new l(It(e, hr)), t = new l(e.getHours()).div(new l(24)), n = new l(e.getMinutes()).div(new l(1440)), s = new l(e.getSeconds()).div(new l(86400)), i = new l(e.getMilliseconds()).div(new l(864e5)), o = new l(e < gi ? 1 : 2);
  return r.plus(t).plus(n).plus(s).plus(i).plus(o);
}, bi = (e, r, t) => {
  if (!r)
    return !0;
  for (let s = 0; s < r.length; s++) {
    const i = r[s];
    if (!(i.optional && K(e[s])))
      return i.type === w.Array ? e[s] instanceof Array ? e.every((o) => n(o, i.subtype ?? w.Any, t)) : !1 : i.rest ? s !== e.length - 1 || s !== r.length - 1 || !(e[s] instanceof Array) ? !1 : e[s].every((o) => n(o, i.type, t)) : n(e[s], i.type, t);
  }
  return !0;
  function n(s, i, o) {
    var a, c, u, d;
    if (s !== null && typeof s == "object" && s.isValid === !1) {
      if (((a = s.error) == null ? void 0 : a.type) === M.TableValueCannotBeResolved)
        throw new Ce();
      if (((c = s.error) == null ? void 0 : c.type) === M.ValueCannotBeResolved)
        throw new De();
      if (((u = s.error) == null ? void 0 : u.type) === M.HasToken)
        throw new ge();
      if (((d = s.error) == null ? void 0 : d.type) === M.TokenCannotBeResolved)
        throw new Ve();
    }
    if (typeof s == "string" && (o != null && o.test(s)))
      throw new ge();
    switch (i) {
      case w.Any:
        return !0;
      case w.Bool:
        return typeof s == "boolean";
      case w.Date:
        return typeof s == "number" || s instanceof l;
      case w.None:
        return K(s);
      case w.Number:
        return typeof s == "number" || s instanceof l;
      case w.String:
        return typeof s == "string";
      default:
        return !1;
    }
  }
}, $o = (e) => e.isInteger(), Ie = (e) => {
  const r = new Date(e);
  return r.setHours(0), r.setMinutes(0), r.setSeconds(0), r.setMilliseconds(0), r;
}, Ni = [
  "MMM d, yyyy",
  "d MMM yyyy",
  "MMMM d, yyyy",
  "d MMMM yyyy",
  "d MMM, yyyy",
  "d MMMM, yyyy",
  "MMM d, yyyy H:m:s",
  "d MMM yyyy H:m:s",
  "MMMM d, yyyy H:m:s",
  "d MMMM yyyy H:m:s",
  "d MMM, yyyy H:m:s",
  "d MMMM, yyyy H:m:s",
  "MMM d, yyyy H:m",
  "d MMM yyyy H:m",
  "MMMM d, yyyy H:m",
  "d MMMM yyyy H:m",
  "d MMM, yyyy H:m",
  "d MMMM, yyyy H:m",
  "MMM d, yyyy h:m:s a",
  "d MMM yyyy h:m:s a",
  "MMMM d, yyyy h:m:s a",
  "d MMMM yyyy h:m:s a",
  "d MMM, yyyy h:m:s a",
  "d MMMM, yyyy h:m:s a",
  "MMM d, yyyy h:m a",
  "d MMM yyyy h:m a",
  "MMMM d, yyyy h:m a",
  "d MMMM yyyy h:m a",
  "d MMM, yyyy h:m a",
  "d MMMM, yyyy h:m a",
  "MMM d, yyyy h a",
  "d MMM yyyy h a",
  "MMMM d, yyyy h a",
  "d MMMM yyyy h a",
  "d MMM, yyyy h a",
  "d MMMM, yyyy h a"
];
function Mi(e) {
  const r = /* @__PURE__ */ new Date();
  for (const t of Ni)
    try {
      const n = wi(e, t, r);
      if (Vn(n))
        return n;
    } catch {
    }
  return null;
}
function Ii(e) {
  return /^(\-|\+)?([0-9]+(\.[0-9]+)?)$/.test(e) ? +e : NaN;
}
const Di = /^(?:(?:(?:0?[1-9]|1[0-2])[\/\-\.](?:[0-2]?[0-9]|3[0-1])[\/\-\.]|(?:[0-2]?[0-9]|3[0-1])[\/\-\.](?:0?[1-9]|1[0-2])[\/\-\.])(?:\d{4}|\d{2})|(?:\d{4}|\d{2})[\/\-\.](?:0?[1-9]|1[0-2])[\/\-\.](?:[0-2]?[0-9]|3[0-1])?)(?:\s(?:(?:[0-1]?[0-9]|2[0-3])(?::[0-5]?[0-9])?(?::[0-5]?[0-9](?:\.\d{1,3})?)?(?:\s(?:am|pm))?))?$/i, Fi = /^([\+-]?\d{4}(?!\d{2}\b))((-?)((0[1-9]|1[0-2])(\3([12]\d|0[1-9]|3[01]))?|W([0-4]\d|5[0-2])(-?[1-7])?|(00[1-9]|0[1-9]\d|[12]\d{2}|3([0-5]\d|6[1-6])))([T\s]((([01]\d|2[0-3])((:?)[0-5]\d)?|24\:?00)([\.,]\d+(?!:))?)?(\17[0-5]\d([\.,]\d+)?)?([zZ]|([\+-])([01]\d|2[0-3]):?([0-5]\d)?)?)?)?$/, Ai = /^(?:[a-z]+\s(?:[0-2]?[0-9]|3[0-1]),|(?:[0-2]?[0-9]|3[0-1])\s[a-z]+,?)\s\d{4}(?:\s|\b)(?:(?:[0-1]?[0-9]|2[0-3])(?::[0-5]?[0-9])?(?::[0-5]?[0-9](?:\.\d*)?)?(?:\s(?:am|pm))?)?$/i, ki = /^(?:[0-1]?[0-9]|2[0-3])(?::[0-5]?[0-9])?(?::[0-5]?[0-9](?:\.\d{1,3})?)?$|^(?:0?[0-9]|1[0-2])(?::[0-5]?[0-9])?(?::[0-5]?[0-9](?:\.\d{1,3})?)?(?:\s(?:AM|PM))?$/i, jo = (e) => /^(0?[1-9]|1[0-2])[\/](0?[1-9]|[12][0-9]|3[01])[\/](\d{4})$/.test(e) || // DD/MM/YYYY or D/M/YYYY
/^(0?[1-9]|[12][0-9]|3[01])[\/](0?[1-9]|1[0-2])[\/](\d{4})$/.test(e) || // YYYY-MM-DD
/^(\d{4})-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$/.test(e) || // YYYY/MM/DD
/^(\d{4})[\/](0[1-9]|1[0-2])[\/](0[1-9]|[12][0-9]|3[01])$/.test(e) || // DD-MMM-YYYY
/^(0?[1-9]|[12][0-9]|3[01])-(Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)-(\d{4})$/.test(e) || // MMM DD, YYYY
/^(Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec) (0?[1-9]|[12][0-9]|3[01]), (\d{4})$/.test(e) || // DD Month YYYY
/^(0?[1-9]|[12][0-9]|3[01]) (January|February|March|April|May|June|July|August|September|October|November|December) (\d{4})$/.test(e) || // Month DD YYYY
/^(January|February|March|April|May|June|July|August|September|October|November|December) (0?[1-9]|[12][0-9]|3[01]) (\d{4})$/.test(e) || // DD.MM.YYYY
/^(0?[1-9]|[12][0-9]|3[01])\.(0?[1-9]|1[0-2])\.(\d{4})$/.test(e) || // Abbreviated formats
/^(Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec) (0?[1-9]|[12][0-9]|3[01])$/.test(e), ue = (e) => {
  let r = 0;
  if (typeof e != "string" || e == "")
    return null;
  const t = /^[+-]?[ ]*[0-9]+(([eE][+-]?[0-9]+)|%)?$/, n = /^[+-]?\$?([0-9]+(,[0-9]{3})*)?(\.[0-9]+)?(([eE][+-]?[0-9]+)|%)?$/, s = /^[+-]?[ ]*[0-9]+[ ]+[0-9]+\/[1-9][0-9]?$/;
  if (e = e.trim(), t.test(e) || n.test(e))
    return e.indexOf("$") > -1 && (e = e.replace("$", "")), e.indexOf(",") > -1 && (e = e.replace(/,/g, "")), e.charAt(e.length - 1) == "%" ? (e = e.slice(0, -1), new l(e).div(100)) : new l(e);
  if (s.test(e)) {
    const i = e.split(" ");
    r = 0;
    for (const o in i)
      if (i[o].indexOf("/") > -1) {
        const a = i[o].split("/");
        r += parseFloat(a[0]) / parseFloat(a[1]);
      } else
        r += Math.abs(parseFloat(i[o]));
    return e.charAt(0) == "-" && (r = -r), new l(r.toPrecision(15));
  } else if (Di.test(e) || Fi.test(e)) {
    const i = new Date(e.replace("-", "/"));
    return isNaN(i.valueOf()) ? null : v(i);
  } else if (Ai.test(e)) {
    const i = Mi(e);
    return i ? v(i) : null;
  } else if (ki.test(e))
    if (/PM/i.test(e) && (r = 0.5), /PM|AM/i.test(e)) {
      e = e.replace(/PM|AM/i, "").trim();
      const i = Ii(e);
      if (isNaN(i)) {
        const o = `1899-12-31T${e}`, a = new Date(o);
        if (isNaN(a.valueOf()))
          return null;
        const c = a.getHours();
        return c > 12 && a.setHours(c - 12), new l(v(a)).mod(new l(0.5)).plus(r);
      } else
        return new l(i).mod(new l(12)).div(new l(24)).plus(new l(r));
    } else {
      const i = `1899-12-31T${e}`, o = new Date(i);
      return isNaN(o.valueOf()) ? null : v(o);
    }
  else
    return null;
}, xi = (e, r) => e.filter((t) => typeof t == "string" ? t.toLowerCase() == r.toLowerCase().toString() : typeof t == "boolean" ? t == r : !1);
function se(e) {
  try {
    return typeof e == "string" && !e.trim() ? new l(0) : new l(e);
  } catch {
    return new l(NaN);
  }
}
const Vi = (e, r, t) => {
  let n = [], s;
  switch (r) {
    case "":
    case "=":
      n = e.filter((i) => typeof i == "string" && !xe(i, !1) ? !1 : (i = se(i), isNaN(i) ? (s = ue(i)) == null ? !1 : we(s, t) : we(i, t)));
      break;
    case ">":
      n = e.filter((i) => typeof i == "string" && !xe(i, !1) ? !1 : (i = se(i), isNaN(i) ? (s = ue(i)) == null ? !1 : Ee(s, t) : Ee(i, t)));
      break;
    case "<":
      n = e.filter((i) => typeof i == "string" && !xe(i, !1) ? !1 : (i = se(i), isNaN(i) ? (s = ue(i)) == null ? !1 : wt(s, t) : wt(i, t)));
      break;
    case ">=":
      n = e.filter((i) => typeof i == "string" && !xe(i, !1) ? !1 : (i = se(i), isNaN(i) ? (s = ue(i)) == null ? !1 : et(s, t) : et(i, t)));
      break;
    case "<=":
      n = e.filter((i) => typeof i == "string" && !xe(i, !1) ? !1 : (i = se(i), isNaN(i) ? (s = ue(i)) == null ? !1 : mt(s, t) : mt(i, t)));
      break;
    case "<>":
      n = e.filter((i) => typeof i == "string" && !xe(i, !1) ? !1 : (i = se(i), isNaN(i) ? (s = ue(i)) == null ? !1 : !we(s, t) : !we(i, t)));
      break;
  }
  return n;
}, Ei = (e, r, t) => {
  let n = [];
  switch (r) {
    case "":
    case "=":
      n = e.filter((s) => typeof s == "string" ? s.toLowerCase() == t.toLowerCase() : typeof s == "boolean" ? s.toString() == t.toLowerCase() : !1);
      break;
    case ">":
      n = e.filter((s) => typeof s == "string" ? s.toLowerCase() > t.toLowerCase() : !1);
      break;
    case "<":
      n = e.filter((s) => typeof s == "string" ? s.toLowerCase() < t.toLowerCase() : !1);
      break;
    case ">=":
      n = e.filter((s) => typeof s == "string" ? s.toLowerCase() >= t.toLowerCase() : !1);
      break;
    case "<=":
      n = e.filter((s) => typeof s == "string" ? s.toLowerCase() <= t.toLowerCase() : !1);
      break;
    case "<>":
      n = e.filter((s) => typeof s == "string" ? s.toLowerCase() != t.toLowerCase() : typeof s == "boolean" ? s.toString() != t.toLowerCase() : !1);
      break;
  }
  return n;
}, xt = (e, r) => {
  if (typeof r != "string" && typeof r != "number" && !(r instanceof l) && typeof r != "boolean")
    throw new Dr(e instanceof Array ? "array" : typeof e);
  typeof r == "number" && (r = new l(r));
  let t = "", n, s = !0, i = !1;
  if (r === "")
    n = 0;
  else if (typeof r == "boolean")
    n = r, i = !0;
  else if (r instanceof l)
    n = r;
  else {
    const o = /^(>=|<=|<>|[=><])/g, a = r.match(o);
    if (a == null)
      n = ue(r);
    else if (a.length == 1)
      t = a[0], n = ue(r.replace(t, ""));
    else
      return null;
    n == null && (n = r.replace(t, ""), s = !1);
  }
  return i ? xi(e, n) : s ? Vi(e, t, n) : Ei(e, t, n.toString());
}, wr = (e, r, t) => {
  typeof r == "number" && (r = new l(r));
  const n = xt(e, r);
  if (n === null || n.length === 0)
    return new l(0);
  const s = [];
  for (let a = 0; a < e.length; a++)
    (n.indexOf(e[a]) > -1 || e[a] !== "" && n.indexOf(+e[a]) > -1) && s.push(a);
  const i = [];
  for (let a = 0; a < t.length; a++)
    s.indexOf(a) > -1 && i.push(t[a]);
  const o = i.map((a) => se(a)).filter((a) => !a.isNaN());
  return o.length === 0 ? new l(0) : o.reduce((a, c) => a.plus(c), new l(0));
}, $e = (e, r, t, n) => e.substring(0, r - 1) + n + e.substring(r - 1 + t), yt = (e) => e == null ? "null" : typeof e == "string" ? e : typeof e == "boolean" ? e ? "TRUE" : "FALSE" : e instanceof Array ? `[${e.map((r) => yt(r)).join(",")}]` : e.toString();
class A {
  evaluate(r, t) {
    try {
      if (!bi(r, this.parameterInfos, t.tokenRegex ? new RegExp(t.tokenRegex) : void 0)) {
        const n = t.currentExpression ? O(t.currentExpression) : [];
        return { isValid: !1, error: { type: M.InvalidParameters, params: n } };
      }
    } catch (n) {
      if (n instanceof G)
        return { isValid: !1, error: { type: n.type, params: n.args } };
      const s = t.currentExpression ? O(t.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: s } };
    }
    try {
      return this.calculate(r, t);
    } catch (n) {
      return n instanceof G ? {
        error: {
          type: n.type,
          params: n.args
        },
        isValid: !1
      } : { error: { type: M.Unknown }, isValid: !1 };
    }
  }
}
class Pi extends A {
  constructor() {
    super();
    f(this, "name", "INDEX");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Array, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    const s = new l(t[1]);
    if (s.lte(new l(0)) || !s.isInteger()) {
      const o = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    if (s.gt(new l(t[0].length))) {
      const o = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    const i = t[0][s.minus(1).toNumber()];
    if (typeof i == "object" && !K(i) && i.canBeResolved === !1)
      throw new De();
    if (n.tokenRegex && typeof i == "string" && new RegExp(n.tokenRegex, "i").test(i))
      throw new ge();
    return { result: i, isValid: !0 };
  }
}
class Oi extends A {
  constructor() {
    super();
    f(this, "name", "ADD");
    f(this, "aliases", ["+"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: new l(t[0]).plus(new l(t[1])), isValid: !0 };
  }
}
class Ti extends A {
  constructor() {
    super();
    f(this, "name", "ADD_MONTHS");
    f(this, "aliases", ["EDATE"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const a = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: a } };
    }
    const s = te(new l(t[0]));
    if (s === null)
      return { isValid: !0, result: 0 };
    const i = t[1] > 0 ? new l(t[1]).floor() : new l(t[1]).ceil(), o = s.getDate();
    return s.setMonth(new l(s.getMonth()).add(i).toNumber()), s.getDate() != o && s.setDate(0), { result: v(s), isValid: !0 };
  }
}
class Ci extends A {
  constructor() {
    super();
    f(this, "name", "AND");
    f(this, "aliases", ["&&"]);
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Bool, optional: !1, rest: !0 }];
  }
  calculate(t, n) {
    if (t[0].length === 0) {
      const s = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: s } };
    }
    return { result: t[0].reduce((s, i) => !!s && !!i, !0), isValid: !0 };
  }
}
class Yi extends A {
  constructor() {
    super();
    f(this, "name", "AVERAGE");
    f(this, "aliases", ["AVG"]);
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, rest: !0, optional: !1, ignoreEmpty: !0 }];
  }
  calculate(t, n) {
    const s = t[0].filter((i) => i !== null);
    return s.length === 0 ? { error: { type: M.InvalidParameters, params: O(n.currentExpression) }, isValid: !1 } : {
      result: s.map((i) => new l(i)).reduce((i, o) => new l(i).plus(new l(o)), new l(0)).div(new l(s.length)),
      isValid: !0
    };
  }
}
class _i extends A {
  constructor() {
    super();
    f(this, "name", "CONCATENATE");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.String, optional: !1, rest: !0 }];
  }
  calculate(t, n) {
    return { result: t[0].reduce((s, i) => s + i, "") || "", isValid: !0 };
  }
}
class Li extends A {
  constructor() {
    super();
    f(this, "name", "DIV");
    f(this, "aliases", ["/"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    var s, i, o, a;
    if (new l(t[1]).eq(new l(0))) {
      const c = (i = (s = n.currentExpression) == null ? void 0 : s.children) != null && i[1] ? O((a = (o = n.currentExpression) == null ? void 0 : o.children) == null ? void 0 : a[1]) : [];
      return { isValid: !1, error: { type: M.DivByZero, params: c } };
    }
    return { result: new l(t[0]).div(new l(t[1])), isValid: !0 };
  }
}
class Si extends A {
  constructor() {
    super();
    f(this, "name", "EQ");
    f(this, "aliases", ["="]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: we(t[0], t[1]), isValid: !0 };
  }
}
class Hi extends A {
  constructor() {
    super();
    f(this, "name", "FIELD");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, optional: !1 }];
  }
  calculate(t, n) {
    var c, u, d, p, h, g, D, N, T;
    const s = new l(t[0]), i = n.fieldValues.get(s.toNumber());
    if (!i)
      return { isValid: !1, error: { type: M.EmptyField } };
    const o = n.tokenRegex ? new RegExp(n.tokenRegex) : null, a = (u = (c = n.currentExpression) == null ? void 0 : c.getParent) == null ? void 0 : u.call(c);
    if (i.length > 0 && i.some(
      (F) => {
        var y;
        return typeof F == "object" && !K(F) && (F.canBeResolved === !1 || !F.isValid && ((y = F.error) == null ? void 0 : y.type) === M.ValueCannotBeResolved);
      }
    ) && ((a == null ? void 0 : a.type) !== X.Operator || (a == null ? void 0 : a.term) !== "INDEX"))
      throw Array.from(((d = n.tables) == null ? void 0 : d.values()) ?? []).some((y) => y.some((b) => b === s.toNumber())) ? new Ce() : new De();
    if (i.length > 0 && i.some(
      (F) => {
        var y;
        return typeof F == "object" && !K(F) && (F.canBeResolved === !1 || !F.isValid && ((y = F.error) == null ? void 0 : y.type) === M.TokenCannotBeResolved);
      }
    ) && ((a == null ? void 0 : a.type) !== X.Operator && (a == null ? void 0 : a.term) !== "INDEX" || !n.tokenCanBeResolved))
      throw new Ve();
    if (ce(n.partialFieldIds ?? [], (F) => s.toNumber() === F) && !((a == null ? void 0 : a.type) === X.Operator && (a == null ? void 0 : a.term) === "INDEX" && ((p = a == null ? void 0 : a.children) == null ? void 0 : p.length) === 2 && ((g = (h = a == null ? void 0 : a.children) == null ? void 0 : h[1]) == null ? void 0 : g.type) === X.Operator && ((N = (D = a == null ? void 0 : a.children) == null ? void 0 : D[1]) == null ? void 0 : N.term) === "ROW"))
      throw Array.from(((T = n.tables) == null ? void 0 : T.values()) ?? []).some((y) => y.some((b) => b === s.toNumber())) ? new Ce() : new De();
    if ((!a || (a == null ? void 0 : a.type) !== X.Operator || (a == null ? void 0 : a.term) !== "INDEX") && i.length > 0 && ce(i, (F) => !!(typeof F == "string" && (o != null && o.test(F)))))
      throw !n.tokenCanBeResolved || ce(n.partialFieldIds ?? [], (F) => s.toNumber() === F) ? new Ve() : new ge();
    if (i.length > 0 && i.every(
      (F) => {
        var y;
        return n.tokenRegex && typeof F == "string" && new RegExp(n.tokenRegex, "i").test(F) || typeof F == "object" && !F.isValid && ((y = F.error) == null ? void 0 : y.type) === M.HasToken;
      }
    ))
      throw !n.tokenCanBeResolved || ce(n.partialFieldIds ?? [], (F) => s.toNumber() === F) ? new Ve() : new ge();
    return {
      isValid: !0,
      result: i
    };
  }
}
class qi extends A {
  constructor() {
    super();
    f(this, "name", "FIXED");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    const s = new l(t[0]), i = new l(Math.floor(t[1] ?? 2)), o = l.round(new l(s).mul(l.pow(new l(10), new l(i)))).div(
      l.pow(new l(10), new l(i))
    );
    return {
      result: i.gt(new l(0)) ? o.toFixed(i.toNumber()) : o.toString(),
      isValid: !0
    };
  }
}
class Bi extends A {
  constructor() {
    super();
    f(this, "name", "IF");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Bool, optional: !1 },
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: t[0] ? t[1] : t[2], isValid: !0 };
  }
}
class Wi extends A {
  constructor() {
    super();
    f(this, "name", "LOWER");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.String, optional: !1 }];
  }
  calculate(t, n) {
    return { result: t[0].toLowerCase(), isValid: !0 };
  }
}
class vi extends A {
  constructor() {
    super();
    f(this, "name", "LT");
    f(this, "aliases", ["<"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: !!wt(t[0], t[1]), isValid: !0 };
  }
}
class Ri extends A {
  constructor() {
    super();
    f(this, "name", "LTE");
    f(this, "aliases", ["<="]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: !!mt(t[0], t[1]), isValid: !0 };
  }
}
class Ui extends A {
  constructor() {
    super();
    f(this, "name", "MAX");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, optional: !1, rest: !0, ignoreEmpty: !0 }];
  }
  calculate(t, n) {
    return t[0].length ? { result: l.max(...t[0].filter((s) => s !== null).map((s) => new l(s))), isValid: !0 } : { result: new l(0), isValid: !0 };
  }
}
class Ji extends A {
  constructor() {
    super();
    f(this, "name", "MIN");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, optional: !1, rest: !0, ignoreEmpty: !0 }];
  }
  calculate(t, n) {
    return t[0].length ? { result: l.min(...t[0].filter((s) => s !== null).map((s) => new l(s))), isValid: !0 } : { result: new l(0), isValid: !0 };
  }
}
class $i extends A {
  constructor() {
    super();
    f(this, "name", "MINUS");
    f(this, "aliases", ["-"]);
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, optional: !1 }];
  }
  calculate(t, n) {
    return { result: new l(t[0]).neg(), isValid: !0 };
  }
}
class ji extends A {
  constructor() {
    super();
    f(this, "name", "MULT");
    f(this, "aliases", ["*"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: new l(t[0]).mul(new l(t[1])), isValid: !0 };
  }
}
class Qi extends A {
  constructor() {
    super();
    f(this, "name", "NEQ");
    f(this, "aliases", ["<>"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: !we(t[0], t[1]), isValid: !0 };
  }
}
class Xi extends A {
  constructor() {
    super();
    f(this, "name", "OR");
    f(this, "aliases", ["||"]);
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Bool, optional: !1, rest: !0 }];
  }
  calculate(t, n) {
    if (!t[0].length) {
      const s = n.currentExpression ? O(n.currentExpression) : [];
      return { error: { type: M.InvalidParameters, params: s }, isValid: !1 };
    }
    return { result: t[0].reduce((s, i) => !!s || !!i, !1), isValid: !0 };
  }
}
class Zi extends A {
  constructor() {
    super();
    f(this, "name", "PROPER");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.String, optional: !1 }];
  }
  calculate(t, n) {
    let s = t[0];
    if (s.length) {
      s = $e(s, 1, 1, s[0].toUpperCase());
      for (let i = 1; i < t[0].length; i++)
        /[a-zA-Z]/.test(s[i - 1]) ? s = $e(s, i + 1, 1, s[i].toLowerCase()) : s = $e(s, i + 1, 1, s[i].toUpperCase());
    }
    return {
      result: s,
      isValid: !0
    };
  }
}
class zi extends A {
  constructor() {
    super();
    f(this, "name", "REPLACE");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 },
      { type: w.String, optional: !1 }
    ];
  }
  calculate(t, n) {
    if (!t[0] || !t[3]) {
      const i = n.currentExpression ? O(n.currentExpression) : [];
      return { error: { type: M.InvalidParameters, params: i }, isValid: !1 };
    }
    return { result: $e(t[0], new l(t[1]).toNumber(), new l(t[2]).toNumber(), t[3]), isValid: !0 };
  }
}
class Gi extends A {
  constructor() {
    super();
    f(this, "name", "ROUND");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    return { result: He(new l(t[0]), t[1] === void 0 ? void 0 : new l(t[1])), isValid: !0 };
  }
}
class Ki extends A {
  constructor() {
    super();
    f(this, "name", "ROUNDDOWN");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    return { result: pr(new l(t[0]), t[1] === void 0 ? void 0 : new l(t[1])), isValid: !0 };
  }
}
class eo extends A {
  constructor() {
    super();
    f(this, "name", "ROUNDUP");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    return { result: dr(new l(t[0]), t[1] === void 0 ? void 0 : new l(t[1])), isValid: !0 };
  }
}
class to extends A {
  constructor() {
    super();
    f(this, "name", "ROW");
    f(this, "parameterInfos");
    this.parameterInfos = [];
  }
  calculate(t, n) {
    return { result: new l((n.currentIdx ?? -1) + 1), isValid: !0 };
  }
}
class ro extends A {
  constructor() {
    super();
    f(this, "name", "SPLIT");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.String, optional: !1 }
    ];
  }
  calculate(t, n) {
    if (!t[1]) {
      const s = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: s } };
    }
    return { result: t[0].split(t[1]).filter((s) => s), isValid: !0 };
  }
}
class no extends A {
  constructor() {
    super();
    f(this, "name", "SUB");
    f(this, "aliases", ["-"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    const s = new l(t[0]), i = new l(t[1]);
    return !s.isNaN() && !i.isNaN() ? { result: s.minus(i), isValid: !0 } : { isValid: !0, result: s.sub(i) };
  }
}
class so extends A {
  constructor() {
    super();
    f(this, "name", "SUBSTITUTE");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.String, optional: !1 },
      { type: w.String, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    const s = t[0].toString(), i = t[1].toString(), o = t[2].toString();
    let a = t[3] === void 0 ? void 0 : new l(t[3]);
    if (i === "")
      return { result: s, isValid: !0 };
    if (typeof a > "u")
      return { result: s.replace(new RegExp(i, "g"), o), isValid: !0 };
    const c = s.split(i), u = [];
    return c.forEach(function(d, p) {
      u.push(d), p < c.length - 1 && u.push(i);
    }), a = a.mul(2).minus(1), a.lt(new l(u.length)) && (u[a.toNumber()] = o), { result: u.join(""), isValid: !0 };
  }
}
class io extends A {
  constructor() {
    super();
    f(this, "name", "SUM");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, optional: !1, rest: !0 }];
  }
  calculate(t, n) {
    return {
      result: t[0].map((s) => new l(s)).reduce((s, i) => s.plus(new l(i)), new l(0)),
      isValid: !0
    };
  }
}
class oo extends A {
  constructor() {
    super();
    f(this, "name", "UPPER");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.String, optional: !1 }];
  }
  calculate(t, n) {
    return { result: t[0].toUpperCase(), isValid: !0 };
  }
}
class ao extends A {
  constructor() {
    super();
    f(this, "name", "WORKDAY");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1 },
      { type: w.Number, optional: !1 },
      { type: w.Array, subtype: w.Date, optional: !0 },
      { type: w.Array, subtype: w.Bool, optional: !0 }
    ];
  }
  calculate(t, n) {
    var p;
    if (t[0] instanceof l && t[0].isNaN()) {
      const h = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: h } };
    }
    let s;
    t[0] === null || t[0] === 0 || (p = t[0]) != null && p.eq(new l(0)) ? s = new Date(1900, 0, 1) : s = te(new l(t[0])), s = Ie(s);
    const i = ae(new l(t[1]));
    if (i.eq(new l(0)))
      return { result: 0, isValid: !0 };
    const o = (t[2] ?? []).map((h) => Ie(te(new l(h)))), a = t[3] ?? [!0, !1, !1, !1, !1, !1, !0];
    if (a.length !== 7 || a.every((h) => !!h)) {
      const h = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: h } };
    }
    const c = i.gt(new l(0)) ? new l(1) : new l(-1);
    let u = i, d = s;
    for (; u.abs().gt(new l(0)); )
      d.setDate(d.getDate() + c.toNumber()), !a[d.getDay()] && !o.find((h) => d.valueOf() === h.valueOf()) && (u = u.minus(c));
    return { result: v(d), isValid: !0 };
  }
}
const vt = (e) => {
  const r = [], t = /* @__PURE__ */ new Set(), n = /* @__PURE__ */ new Map();
  return e.forEach((i) => n.set(i.populatedFieldId, i)), e.forEach((i) => s(i)), r;
  function s(i) {
    t.has(i.populatedFieldId) || (t.add(i.populatedFieldId), qe(i).forEach((o) => {
      o.fieldId !== void 0 && n.has(o.fieldId) && s(n.get(o.fieldId));
    }), r.push(i));
  }
};
class uo extends A {
  constructor() {
    super();
    f(this, "name", "GT");
    f(this, "aliases", [">"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: !!Ee(t[0], t[1]), isValid: !0 };
  }
}
class lo extends A {
  constructor() {
    super();
    f(this, "name", "GTE");
    f(this, "aliases", [">="]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Any, optional: !1 },
      { type: w.Any, optional: !1 }
    ];
  }
  calculate(t, n) {
    return { result: !!et(t[0], t[1]), isValid: !0 };
  }
}
class co extends A {
  constructor() {
    super();
    f(this, "name", "DATE");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !0 },
      { type: w.Number, optional: !0 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    if (t.length !== 3 && t.length !== 6) {
      const p = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: p } };
    }
    const s = ae(new l(t[0])), i = ae(new l(t[1])), o = ae(new l(t[2])), a = t[3] === void 0 ? new l(0) : ae(new l(t[3])), c = t[4] === void 0 ? new l(0) : ae(new l(t[4])), u = t[5] === void 0 ? new l(0) : ae(new l(t[5]));
    if (s.lt(new l(0)) || s.gt(new l(9999))) {
      const p = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: p } };
    }
    const d = new Date(s.toNumber(), i.minus(1).toNumber(), o.toNumber(), a.toNumber(), c.toNumber(), u.toNumber());
    if (d.getFullYear() > 9999 || isNaN(d.valueOf())) {
      const p = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: p } };
    }
    return {
      isValid: !0,
      result: v(d)
    };
  }
}
class fo extends A {
  constructor() {
    super();
    f(this, "name", "ABS");
    f(this, "aliases", ["+"]);
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Number, optional: !1 }];
  }
  calculate(t, n) {
    return { result: new l(t[0]).abs(), isValid: !0 };
  }
}
class po extends A {
  constructor() {
    super();
    f(this, "name", "COUNT");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Any, optional: !1, rest: !0 }];
  }
  calculate(t, n) {
    const s = t[0].filter((i) => !!(typeof i == "number" || i instanceof l || typeof i == "string" && i.trim().length && !isNaN(+i.trim())));
    return { result: new l(s.length), isValid: !0 };
  }
}
class ho extends A {
  constructor() {
    super();
    f(this, "name", "FIND");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.String, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    const s = new l(t[2] ?? 1);
    if (s.lt(new l(1))) {
      const o = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    const i = t[1].indexOf(t[0], s.minus(1).toNumber());
    if (i === -1) {
      const o = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    return { isValid: !0, result: new l(i + 1) };
  }
}
class wo extends A {
  constructor() {
    super();
    f(this, "name", "JOIN");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.Array, subtype: w.String, optional: !1 }
    ];
  }
  calculate(t, n) {
    return {
      isValid: !0,
      result: t[1].map((s) => s.trim()).join(t[0])
    };
  }
}
class mo extends A {
  constructor() {
    super();
    f(this, "name", "NOW");
    f(this, "parameterInfos");
    this.parameterInfos = [];
  }
  calculate(t, n) {
    return { isValid: !0, result: v(/* @__PURE__ */ new Date()) };
  }
}
class yo extends A {
  constructor() {
    super();
    f(this, "name", "TODAY");
    f(this, "parameterInfos");
    this.parameterInfos = [];
  }
  calculate(t, n) {
    const s = /* @__PURE__ */ new Date();
    return s.setHours(0), s.setMinutes(0), s.setSeconds(0), s.setMilliseconds(0), { isValid: !0, result: v(s) };
  }
}
const go = (e, r, t, n, s, i) => {
  var h, g, D, N, T, F;
  const o = mr(e), a = /* @__PURE__ */ new Map(), c = /* @__PURE__ */ new Map();
  o.forEach((y) => c.set(y.populatedFieldId, y)), o.forEach((y) => p(y));
  const u = /* @__PURE__ */ new Map(), d = r.slice();
  if (s != null && s.length) {
    for (const y of s)
      if (!ce(r, (b) => b.fieldId === y) && !u.has(y)) {
        const b = e.find((I) => I.populatedFieldId === y);
        b && (u.set(y, { expression: b, all: !0, forceEvaluate: !0 }), d.push({
          fieldId: y,
          indices: (h = t.get(y)) != null && h.length ? at(0, Math.max(t.get(y).length, 1)) : [0],
          forceEvaluate: !0
        }));
      }
  }
  if (i != null && i.length)
    for (const y of e)
      qe(y).some(
        (I) => I.type === ne.CurrentRow && i.some((x) => {
          const V = n.get(x);
          return V != null && V.length ? I.fieldId === void 0 || V.indexOf(I.fieldId) !== -1 : !1;
        })
      ) && (u.set(y.populatedFieldId, { expression: y, all: !0, forceEvaluate: !0 }), d.push({
        fieldId: y.populatedFieldId,
        indices: (g = t.get(y.populatedFieldId)) != null && g.length ? at(0, Math.max(t.get(y.populatedFieldId).length, 1)) : [0],
        forceEvaluate: !0
      }));
  for (; d.length; ) {
    const y = d.shift();
    if (y != null && y.forceEvaluate) {
      const b = e.find((I) => I.populatedFieldId === y.fieldId);
      b && !u.has(y.fieldId) && u.set(y.fieldId, { expression: b, indices: y.indices, forceEvaluate: !0 });
    }
    for (const b of o) {
      const I = u.get(b.populatedFieldId);
      if (!((D = c.get(b.populatedFieldId)) != null && D.isValid))
        continue;
      const V = qe(b).filter(
        (C) => C.fieldId === (y == null ? void 0 : y.fieldId) && (C.type === ne.All || C.type === ne.SpecificIdx && (y == null ? void 0 : y.indices) && y.indices.indexOf(C.index) !== -1 || C.type === ne.CurrentRow)
      );
      if (V.length) {
        for (const C of V)
          if (!(I && !((N = I.indices) != null && N.length)))
            if (C.type === ne.All || C.type === ne.SpecificIdx) {
              if (u.set(b.populatedFieldId, { expression: b, all: !0 }), r.find((H) => +H.fieldId === b.populatedFieldId))
                continue;
              const Y = {
                fieldId: b.populatedFieldId,
                indices: (T = t.get(b.populatedFieldId)) != null && T.length ? at(0, t.get(b.populatedFieldId).length) : [0],
                forceEvaluate: !0
              };
              d.push(Y);
              continue;
            } else {
              const Y = new Set((F = y == null ? void 0 : y.indices) == null ? void 0 : F.concat((I == null ? void 0 : I.indices) ?? []));
              if (u.set(b.populatedFieldId, { expression: b, indices: Array.from(Y).sort() }), r.find((q) => q.fieldId === b.populatedFieldId))
                continue;
              const H = { fieldId: b.populatedFieldId, indices: (y == null ? void 0 : y.indices) ?? [], forceEvaluate: !0 };
              d.push(H);
            }
      }
    }
  }
  return Array.from(u.values()).map((y) => {
    const b = r.find((x) => x.fieldId === y.expression.populatedFieldId);
    if (b != null && b.forceEvaluate || y.forceEvaluate)
      return y;
    const I = !(b != null && b.indices) || !y.indices ? y.indices : y.indices.filter((x) => b.indices.indexOf(x) === -1);
    return { ...y, indices: I, ignoreIndices: y.all ? (b == null ? void 0 : b.indices) ?? [] : [] };
  });
  function p(y) {
    if (a.has(y.populatedFieldId)) return a.get(y.populatedFieldId);
    const b = qe(y);
    return b.forEach((I) => {
      !K(I.fieldId) && c.has(I.fieldId) && b.push(...p(c.get(I.fieldId)));
    }), a.set(y.populatedFieldId, b), b;
  }
};
function mr(e) {
  const r = /* @__PURE__ */ new Set(), t = /* @__PURE__ */ new Set(), n = /* @__PURE__ */ new Set();
  function s(i) {
    if (n.has(i.populatedFieldId)) return !0;
    if (t.has(i.populatedFieldId) || r.has(i.populatedFieldId)) return !1;
    r.add(i.populatedFieldId), t.add(i.populatedFieldId);
    const o = qe(i).map((a) => e.find((c) => c.populatedFieldId === a.fieldId)).filter((a) => !!a);
    for (const a of o)
      if (!s(a))
        return t.delete(i.populatedFieldId), !1;
    return t.delete(i.populatedFieldId), n.add(i.populatedFieldId), !0;
  }
  for (const i of e.filter((o) => o.isValid))
    s(i);
  return Array.from(n).map((i) => e.find((o) => o.populatedFieldId === i)).filter((i) => !!i);
}
class bo extends A {
  constructor() {
    super();
    f(this, "name", "YEAR");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Date, optional: !1, rest: !1 }];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const s = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: s } };
    }
    return { isValid: !0, result: te(new l(t[0])).getFullYear() };
  }
}
class No extends A {
  constructor() {
    super();
    f(this, "name", "MONTH");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Date, optional: !1, rest: !1 }];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const s = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: s } };
    }
    return { isValid: !0, result: new l(te(new l(t[0])).getMonth() + 1) };
  }
}
class Mo extends A {
  constructor() {
    super();
    f(this, "name", "DAY");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Date, optional: !1, rest: !1 }];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const s = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: s } };
    }
    return { isValid: !0, result: new l(te(new l(t[0])).getDate()) };
  }
}
class Io extends A {
  constructor() {
    super();
    f(this, "name", "DAYS360");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1, rest: !1 },
      { type: w.Date, optional: !1, rest: !1 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN() || t[1] instanceof l && t[1].isNaN()) {
      const o = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    t[0] = te(new l(t[0])), t[1] = te(new l(t[1]));
    let s = t[0].getDate(), i = t[1].getDate();
    return s === 31 && (s = s - 1), t[0].getMonth() === 1 && (Bt(t[0]) && s === 29 || Bt(t[0]) && s === 28) && (s = 30), i === 31 && s === 30 && (i = i - 1), {
      isValid: !0,
      result: new l(
        (t[1].getFullYear() - t[0].getFullYear()) * 360 + (t[1].getMonth() - t[0].getMonth()) * 30 + i - s
      )
    };
  }
}
class Do extends A {
  constructor() {
    super();
    f(this, "name", "EOMONTH");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1 },
      { type: w.Number, optional: !1 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const u = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: u } };
    }
    const s = te(new l(t[0])), i = new l(t[1]), o = i.gt(new l(0)) ? i.floor() : i.ceil(), a = Be(s, o.plus(new l(1)).toNumber());
    a.setDate(1);
    const c = Ie(st(a, -1));
    return { result: v(c), isValid: !0 };
  }
}
class Fo extends A {
  constructor() {
    super();
    f(this, "name", "NETWORKDAYS");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1 },
      { type: w.Date, optional: !1 },
      { type: w.Array, subtype: w.Date, optional: !0 },
      { type: w.Array, subtype: w.Bool, optional: !0 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN() || t[1] instanceof l && t[1].isNaN()) {
      const h = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: h } };
    }
    let s = Ie(te(new l(t[0]))), i = Ie(te(new l(t[1]))), o = !1;
    s > i && ([s, i] = [i, s], o = !0);
    const a = (t[2] ?? []).map((h) => Ie(te(new l(h)))), c = t[3] ?? [!0, !1, !1, !1, !1, !1, !0];
    if (c.length !== 7) {
      const h = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: h } };
    }
    const u = 1;
    let d = s, p = 0;
    for (; d <= i; )
      !c[d.getDay()] && !a.some((h) => kn(h, d)) && p++, d.setDate(d.getDate() + u), d.setHours(0);
    return { result: new l(o ? -p : p), isValid: !0 };
  }
}
class Ao extends A {
  constructor() {
    super();
    f(this, "name", "WEEKNUM");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const a = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: a } };
    }
    const s = Ie(te(new l(t[0]))), i = new l(t[1] ?? 1).floor();
    let o = 0;
    switch (i.toNumber()) {
      case 1:
      case 17:
        o = 0;
        break;
      case 2:
      case 3:
      case 11:
        o = 1;
        break;
      case 12:
        o = 2;
        break;
      case 13:
        o = 3;
        break;
      case 14:
        o = 4;
        break;
      case 15:
        o = 5;
        break;
      case 16:
        o = 6;
        break;
      default:
        const a = O(n.currentExpression);
        return { isValid: !1, error: { type: M.InvalidParameters, params: a } };
    }
    return { isValid: !0, result: new l(ir(s, { weekStartsOn: o, firstWeekContainsDate: 4 })) };
  }
}
class ko extends A {
  constructor() {
    super();
    f(this, "name", "WEEKDAY");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN()) {
      const a = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: a } };
    }
    const s = Ie(te(new l(t[0]))), i = new l(t[1] ?? 1).floor();
    if (!i.eq(1) && !i.eq(2) && !i.eq(3)) {
      const a = O(n.currentExpression);
      return { error: { type: M.InvalidParameters, params: a }, isValid: !1 };
    }
    let o = s.getDay();
    switch (i.toNumber()) {
      case 1:
        o = o + 1;
        break;
      case 2:
        o = o === 0 ? 7 : o;
        break;
      case 3:
        o = (o + 6) % 7;
        break;
    }
    return { isValid: !0, result: new l(o) };
  }
}
class xo extends A {
  constructor() {
    super();
    f(this, "name", "TEXT");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Any, optional: !1, rest: !1 }];
  }
  calculate(t, n) {
    return gt(t[0], n);
  }
}
function gt(e, r) {
  if (K(e))
    return { isValid: !0, result: "" };
  if (typeof e == "string")
    return { isValid: !0, result: e.trim() };
  if (typeof e == "number")
    return { isValid: !0, result: e.toString() };
  if (e instanceof l)
    return { isValid: !0, result: e.toString() };
  if (typeof e == "boolean")
    return { isValid: !0, result: e ? "TRUE" : "FALSE" };
  if (e instanceof Date)
    return gt(v(e), r);
  if (e instanceof Array)
    return e.length === 0 ? { isValid: !0, result: "" } : {
      isValid: !0,
      result: e.map((n) => gt(n, r).result ?? "").join(",")
    };
  const t = r.currentExpression ? O(r.currentExpression) : [];
  return { isValid: !1, error: { type: M.InvalidParameters, params: t } };
}
class Vo extends A {
  constructor() {
    super();
    f(this, "name", "VALUE");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Any, optional: !1 }];
  }
  calculate(t, n) {
    return Eo(t[0], n);
  }
}
function Eo(e, r) {
  if (K(e))
    return { isValid: !0, result: new l(0) };
  if (typeof e == "number")
    return { isValid: !0, result: new l(e) };
  if (e instanceof l)
    return { isValid: !0, result: e };
  if (typeof e == "string") {
    if (e === "")
      return { isValid: !0, result: new l(0) };
    const t = ue(e);
    return K(t) ? { isValid: !1, error: { type: M.InvalidParameters, params: O(r.currentExpression) } } : { isValid: !0, result: t };
  }
  return typeof e == "boolean" ? { isValid: !0, result: e ? new l(1) : new l(0) } : e instanceof Date ? {
    isValid: !0,
    result: e.getFullYear() === 1970 && e.getMonth() === 0 && e.getDate() === 1 ? v(e).minus(new l(25569)) : v(e)
  } : {
    isValid: !1,
    error: {
      type: M.CannotCastType,
      params: [[e instanceof Array ? "array" : typeof e, "number"], O(r.currentExpression)]
    }
  };
}
class Po extends A {
  constructor() {
    super();
    f(this, "name", "LEFT");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    const s = t[0], i = ae(new l(t[1] ?? 1));
    if (i.lt(new l(0))) {
      const o = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    return { isValid: !0, result: s.substring(0, i.toNumber()) };
  }
}
class Oo extends A {
  constructor() {
    super();
    f(this, "name", "RIGHT");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.String, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    const s = t[0], i = ae(new l(t[1] ?? 1));
    if (i.lt(new l(0))) {
      const o = n.currentExpression ? O(n.currentExpression) : [];
      return { isValid: !1, error: { type: M.InvalidParameters, params: o } };
    }
    return { isValid: !0, result: s.substring(s.length - i.toNumber()) };
  }
}
class To extends A {
  constructor() {
    super();
    f(this, "name", "TRIM");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.String, optional: !1 }];
  }
  calculate(t, n) {
    return { result: t[0].trim(), isValid: !0 };
  }
}
class Co extends A {
  constructor() {
    super();
    f(this, "name", "TRUNC");
    f(this, "alias", ["TRUNCATES"]);
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Number, optional: !1 },
      { type: w.Number, optional: !0 }
    ];
  }
  calculate(t, n) {
    const s = new l(t[0]), i = ae(new l(t[1] ?? 0));
    return {
      isValid: !0,
      result: s.gt(0) ? kt(new l(s), new l(10).pow(new l(i).neg())) : At(new l(s), new l(10).pow(new l(i).neg()))
    };
  }
}
class Yo extends A {
  constructor() {
    super();
    f(this, "name", "NOT");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.Bool, optional: !1 }];
  }
  calculate(t, n) {
    return { isValid: !0, result: !t[0] };
  }
}
class _o extends A {
  constructor() {
    super();
    f(this, "name", "COLUMN");
    f(this, "parameterInfos");
    this.parameterInfos = [];
  }
  calculate(t, n) {
    const s = n.populatedFieldId;
    if (n.tables)
      for (const [i, o] of n.tables) {
        const a = o.indexOf(s);
        if (a !== -1)
          return { isValid: !0, result: new l(a + 1) };
      }
    return { isValid: !0, result: new l(0) };
  }
}
class Lo extends A {
  constructor() {
    super();
    f(this, "name", "DATEDIF");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Date, optional: !1, rest: !1 },
      { type: w.Date, optional: !1, rest: !1 },
      { type: w.String, optional: !1, rest: !1 }
    ];
  }
  calculate(t, n) {
    if (t[0] instanceof l && t[0].isNaN() || t[1] instanceof l && t[1].isNaN()) {
      const a = O(n.currentExpression);
      return { isValid: !1, error: { type: M.InvalidParameters, params: a } };
    }
    const s = te(new l(t[0])), i = te(new l(t[1]));
    switch (t[2]) {
      case "Y":
        return { isValid: !0, result: new l(Pn(i, s)) };
      case "M":
        return { isValid: !0, result: new l(En(i, s)) };
      case "D":
        return { isValid: !0, result: new l(It(i, s)) };
      case "YD":
        return { isValid: !0, result: ct(s, i, !0)[2] };
      case "YM":
        return { isValid: !0, result: ct(s, i, !1)[1] };
      case "MD":
        return { isValid: !0, result: ct(s, i, !1)[2] };
      default:
        return { isValid: !1, error: { type: M.InvalidParameters } };
    }
  }
}
const lt = 12;
function ct(e, r, t) {
  let n = 1;
  e > r && ([e, r] = [r, e], n = -1);
  let s = r.getFullYear() - e.getFullYear();
  s = Lt(e, s) > r ? s - 1 : s;
  let i = Lt(e, s);
  var o = 0;
  t || (o = r.getMonth() - e.getMonth(), o = o > 0 ? o : o == 0 ? Be(i, lt - 1) > r ? 0 : lt - 1 : o + lt, o = Be(i, o) > r ? o - 1 : o, i = Be(i, o));
  const a = It(r, i);
  return [new l(n * s), new l(n * o), new l(n * a)];
}
class So extends A {
  constructor() {
    super();
    f(this, "name", "COUNTIF");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Array, subtype: w.Any, optional: !1, rest: !1 },
      { type: w.Any, optional: !1, rest: !1 }
    ];
  }
  calculate(t, n) {
    var s, i;
    try {
      const o = xt(t[0], t[1]);
      return o === null ? { isValid: !0, result: new l(0) } : { isValid: !0, result: new l(o.length) };
    } catch (o) {
      if (o instanceof G) {
        const a = O((i = (s = n.currentExpression) == null ? void 0 : s.children) == null ? void 0 : i[1]);
        o.args.push(a);
      }
      throw o;
    }
  }
}
class Ho extends A {
  constructor() {
    super();
    f(this, "name", "SUMIF");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Array, subtype: w.Any, optional: !1, rest: !1 },
      { type: w.Any, optional: !1, rest: !1 },
      { type: w.Array, subtype: w.Any, optional: !0, rest: !1 }
    ];
  }
  calculate(t, n) {
    var a, c;
    const s = t[0], i = t[1], o = t[2] ?? s;
    try {
      return { isValid: !0, result: wr(s, i, o) };
    } catch (u) {
      if (u instanceof G) {
        const d = O((c = (a = n.currentExpression) == null ? void 0 : a.children) == null ? void 0 : c[1]);
        u.args.push(d);
      }
      throw u;
    }
  }
}
class qo extends A {
  constructor() {
    super();
    f(this, "name", "AVERAGEIF");
    f(this, "parameterInfos");
    this.parameterInfos = [
      { type: w.Array, subtype: w.Any, optional: !1, rest: !1 },
      { type: w.Any, optional: !1, rest: !1 },
      { type: w.Array, subtype: w.Any, optional: !0, rest: !1 }
    ];
  }
  calculate(t, n) {
    var a, c;
    const s = t[0], i = t[1], o = t[2] ?? s;
    try {
      const u = wr(s, i, o);
      let d = xt(s, i), p = d === null ? 0 : d.length, h = new l(0);
      return p !== 0 && (h = new l(u).div(new l(p))), { isValid: !0, result: h };
    } catch (u) {
      if (u instanceof G) {
        const d = O((c = (a = n.currentExpression) == null ? void 0 : a.children) == null ? void 0 : c[1]);
        u.args.push(d);
      }
      throw u;
    }
  }
}
const Rt = (e, r, t) => {
  if (!t)
    return e;
  switch (t.type) {
    case Oe.date:
      return bt(e, t, r);
    case Oe.time:
      return Nt(e, t, r);
    case Oe.number:
      return gr(e, t, r);
    case Oe.checkbox:
      return Bo(e, t);
    default:
      return yr(e, t);
  }
}, Bo = (e, r, t) => {
  var n;
  return e == null ? [""] : e instanceof Date ? [((n = v(e)) == null ? void 0 : n.toString()) ?? ""] : typeof e == "boolean" ? [e.toString().toUpperCase()] : e instanceof Array ? e.map((s) => yr(s, { id: r.id, type: Oe.string, multiple: !1 })).filter((s) => s) : e instanceof l ? [e.toString()] : typeof e == "object" ? [""] : [(e == null ? void 0 : e.toString()) ?? ""];
}, yr = (e, r, t) => {
  var n;
  return e == null ? "" : e instanceof Date ? ((n = v(e)) == null ? void 0 : n.toString()) ?? "" : typeof e == "boolean" ? e.toString().toUpperCase() : e instanceof Array ? r.multiple ? e : e.length > 0 ? e.filter((s) => s).join(",") : "" : e instanceof l ? e.toString() : typeof e == "object" ? "" : (e == null ? void 0 : e.toString()) ?? "";
}, gr = (e, r, t) => {
  if (e == null)
    return "";
  if (e instanceof Date)
    return He(v(e), new l(r.decimalLength ?? 5)).toString();
  if (typeof e == "boolean")
    return e ? "1" : "0";
  if (typeof e == "string") {
    if (t.tokenRegex && new RegExp(`^${t.tokenRegex}$`, "i").test(e))
      return e;
    if (!e.trim())
      return "";
    const n = se(e);
    return n.isNaN() ? "" : He(n, new l(r.decimalLength ?? 5)).toString();
  } else if (e instanceof Array) {
    if (r.multiple)
      return e.map((n) => gr(n, r, t));
    if (!e.length || e.some((n) => se(n).isNaN()))
      return "";
    {
      const n = e.filter((i) => i !== "").map((i) => se(i).toString()).join("");
      if (isNaN(+n))
        return "";
      const s = se(n);
      return He(s, new l(r.decimalLength ?? 5)).toString();
    }
  } else return typeof e == "number" || e instanceof l ? He(new l(e), new l(r.decimalLength ?? 5)).toString() : "";
}, bt = (e, r, t) => {
  if (K(e))
    return "";
  if (typeof e == "number")
    return e;
  if (e instanceof l)
    return e.toNumber();
  if (e instanceof Date)
    return v(e).toNumber();
  if (typeof e == "string") {
    if (!e.trim())
      return "";
    if (t.tokenRegex && new RegExp(`^${t.tokenRegex}$`, "i").test(e))
      return e;
    const n = ue(e);
    return n !== null && !n.isNaN() ? n.toNumber() : "";
  } else return e instanceof Array ? e.length !== 1 && !r.multiple ? "" : r.multiple ? e.map((n) => bt(n, r, t)) : bt(e[0], r, t) : "";
}, Nt = (e, r, t) => {
  if (e instanceof Date) {
    const n = new Date(1900, 0, 1);
    return n.setHours(e.getHours()), n.setMinutes(e.getMinutes()), n.setSeconds(e.getSeconds()), n.setMilliseconds(0), v(n).mod(new l(1)).toNumber();
  } else {
    if (typeof e == "number" || e instanceof l)
      return new l(e).mod(new l(1)).toNumber();
    if (e instanceof Array)
      return e.length !== 1 && !r.multiple ? "" : r.multiple ? e.map((n) => Nt(n, r, t)) : Nt(e[0], r, t);
    if (typeof e == "object" || typeof e == "boolean")
      return "";
    if (typeof e == "string") {
      if (!e.trim())
        return "";
      if (t.tokenRegex && new RegExp(`^${t.tokenRegex}$`, "i").test(e))
        return e;
      const n = ue(e);
      return n === null || n.isNaN() ? "" : n.toNumber();
    } else
      return "";
  }
};
class Wo extends A {
  constructor() {
    super();
    f(this, "name", "DATEVALUE");
    f(this, "parameterInfos");
    this.parameterInfos = [{ type: w.String, optional: !1, rest: !1 }];
  }
  calculate(t, n) {
    const s = t[0].trim();
    if (!s)
      return { isValid: !1, error: { type: M.InvalidParameters, params: O(n.currentExpression) } };
    const i = [
      // MM/DD/YYYY or M/D/YYYY
      /^(\d{1,2})\/(\d{1,2})\/(\d{4})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // MM-DD-YYYY or M-D-YYYY
      /^(\d{1,2})-(\d{1,2})-(\d{4})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // YYYY-MM-DD
      /^(\d{4})-(\d{1,2})-(\d{1,2})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // DD-MMM-YYYY
      /^(\d{1,2})-(Jan|January|Feb|February|Mar|March|Apr|April|May|Jun|June|Jul|July|Aug|August|Sep|September|Oct|October|Nov|November|Dec|December)-(\d{4})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // MMM DD, YYYY
      /^(Jan|January|Feb|February|Mar|March|Apr|April|May|Jun|June|Jul|July|Aug|August|Sep|September|Oct|October|Nov|November|Dec|December)[\-\/\s\.](\d{1,2}), (\d{4})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // MMM DD
      /^(Jan|January|Feb|February|Mar|March|Apr|April|May|Jun|June|Jul|July|Aug|August|Sep|September|Oct|October|Nov|November|Dec|December)[\-\/\s\.](\d{1,2})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // DD MMM
      /^(\d{1,2})[\-\/\s\.](Jan|January|Feb|February|Mar|March|Apr|April|May|Jun|June|Jul|July|Aug|August|Sep|September|Oct|October|Nov|November|Dec|December)\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/,
      // MM/DD
      /^(\d{1,2})[\/\-\.](\d{1,2})\s?((([01]?[0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?)|((0?[1-9]|1[0-2]):[0-5][0-9](\s)?(AM|PM|am|pm)))?$/
    ], o = {
      Jan: 0,
      January: 0,
      Feb: 1,
      February: 1,
      Mar: 2,
      March: 2,
      Apr: 3,
      April: 3,
      May: 4,
      Jun: 5,
      June: 5,
      Jul: 6,
      July: 6,
      Aug: 7,
      August: 7,
      Sep: 8,
      September: 8,
      Oct: 9,
      October: 9,
      Nov: 10,
      November: 10,
      Dec: 11,
      December: 11
    };
    let a = null;
    for (const p of i) {
      const h = s.match(p);
      if (h)
        try {
          if (p === i[0]) {
            const [g, D, N, T] = h;
            a = new Date(+T, +D - 1, +N);
          } else if (p === i[1]) {
            const [g, D, N, T] = h;
            a = new Date(+T, +D - 1, +N);
          } else if (p === i[2]) {
            const [g, D, N, T] = h;
            a = new Date(+D, +N - 1, +T);
          } else if (p === i[3]) {
            const [g, D, N, T] = h;
            a = new Date(+T, o[N], +D);
          } else if (p === i[4]) {
            const [g, D, N, T] = h;
            a = new Date(+T, o[D], +N);
          } else if (p === i[5]) {
            const [g, D, N] = h;
            a = new Date((/* @__PURE__ */ new Date()).getFullYear(), o[D], +N);
          } else if (p === i[6]) {
            const [g, D, N] = h;
            a = new Date((/* @__PURE__ */ new Date()).getFullYear(), o[N], +D);
          } else if (p === i[7]) {
            const [g, D, N] = h;
            a = new Date((/* @__PURE__ */ new Date()).getFullYear(), +D - 1, +N);
          }
        } catch {
          const g = O(n.currentExpression);
          return { isValid: !1, error: { type: M.InvalidParameters, params: g } };
        }
    }
    if (a && !isNaN(a.valueOf()))
      return a.setHours(0), a.setMinutes(0), a.setSeconds(0), a.setMilliseconds(0), { isValid: !0, result: v(a) };
    const c = se(s);
    if (!c.isNaN())
      return { isValid: !0, result: c };
    const u = new Date(s.replace("-", "/"));
    if (!isNaN(u.valueOf()))
      return u.setHours(0), u.setMinutes(0), u.setSeconds(0), u.setMilliseconds(0), { isValid: !0, result: v(u) };
    const d = O(n.currentExpression);
    return { isValid: !1, error: { type: M.InvalidParameters, params: d } };
  }
}
class vo {
  constructor(r) {
    f(this, "functions");
    this.tokenRegex = r, this.functions = [], this.registerDefaultFunctions();
  }
  registerDefaultFunctions() {
    const r = [
      new Oi(),
      new fo(),
      new Hi(),
      new Pi(),
      new to(),
      new po(),
      new Ci(),
      new so(),
      new Yi(),
      new Li(),
      new co(),
      new _i(),
      new Bi(),
      new vi(),
      new Ui(),
      new $i(),
      new ji(),
      new no(),
      new io(),
      new Si(),
      new Qi(),
      new qi(),
      new Wi(),
      new Ri(),
      new Ji(),
      new Xi(),
      new Zi(),
      new zi(),
      new Gi(),
      new eo(),
      new Ki(),
      new ro(),
      new oo(),
      new Ti(),
      new ao(),
      new uo(),
      new lo(),
      new ho(),
      new wo(),
      new mo(),
      new yo(),
      new bo(),
      new No(),
      new Mo(),
      new Io(),
      new Do(),
      new Fo(),
      new ko(),
      new Ao(),
      new xo(),
      new Vo(),
      new Po(),
      new Oo(),
      new To(),
      new Co(),
      new Yo(),
      new _o(),
      new Lo(),
      new So(),
      new Ho(),
      new qo(),
      new Wo()
    ];
    for (const t of r)
      this.register(t);
  }
  register(r) {
    this.functions.push(r);
  }
  evaluate(r, t, n) {
    const s = this.functions.find((o) => !!(o.name === r || o.aliases && o.aliases.indexOf(r) !== -1 && (o.parameterInfos.length === t.length || o.parameterInfos.some((a) => a.rest) && o.parameterInfos.length <= t.length)));
    if (!s)
      return { isValid: !1, error: { type: M.InvalidExpression } };
    let i = [];
    try {
      i = this.validateAndNormalizeParameters(s, t, n);
    } catch (o) {
      if (o instanceof G) {
        const a = O(n.currentExpression);
        return { isValid: !1, error: { type: o.type, params: o.args.concat(a) } };
      }
      return {
        isValid: !1,
        error: { type: M.InvalidParameters, params: o instanceof le ? o.args : [] }
      };
    }
    return s.evaluate(i, n);
  }
  validateAndNormalizeParameters(r, t, n) {
    if (t.length < r.parameterInfos.filter((s) => !s.optional && !s.rest).length)
      throw new le();
    return r.parameterInfos.map((s, i) => s.rest ? t[i] ? t.slice(i).reduce((o, a) => {
      try {
        return o.push(
          ...this.validateAndNormalizeParameterNode(
            a,
            {
              type: w.Array,
              subtype: s.type,
              rest: !0,
              optional: s.optional,
              ignoreEmpty: !!s.ignoreEmpty
            },
            n
          )
        ), o;
      } catch (c) {
        c instanceof G && o.push({
          isValid: !1,
          error: {
            type: c.type
          }
        });
      } finally {
        return o;
      }
    }, []) : [] : this.validateAndNormalizeParameterNode(t[i], s, n));
  }
  validateAndNormalizeParameterNode(r, t, n) {
    var o;
    if (!r)
      return;
    const s = n.currentExpression, i = ve(r, n, this);
    if (n.currentExpression = s, !i.isValid)
      switch ((o = i.error) == null ? void 0 : o.type) {
        case M.HasToken:
          throw new ge();
        case M.ValueCannotBeResolved:
          throw new De();
        case M.TokenCannotBeResolved:
          throw new Ve();
        case M.TableValueCannotBeResolved:
          throw new Ce();
        default:
          throw new le();
      }
    try {
      return this.validateAndNormalizeValue(i.result, t, n);
    } catch (a) {
      if (a instanceof G) {
        const c = O(r);
        a.args.push(c);
      }
      throw a;
    }
  }
  validateAndNormalizeValue(r, t, n) {
    var i, o, a, c;
    if (r !== null && typeof r == "object" && !K(r) && (r.canBeResolved === !1 || !r.isValid && ((i = r.error) == null ? void 0 : i.type) === M.ValueCannotBeResolved))
      throw new De();
    if (r !== null && typeof r == "object" && !K(r) && !r.isValid && ((o = r.error) == null ? void 0 : o.type) === M.TableValueCannotBeResolved)
      throw new Ce();
    if (r !== null && typeof r == "object" && !K(r) && !r.isValid && ((a = r.error) == null ? void 0 : a.type) === M.TokenCannotBeResolved)
      throw new Ve();
    const s = this.tokenRegex ? new RegExp(this.tokenRegex, "i") : null;
    if (this.tokenRegex && typeof r == "string" && (s != null && s.test(r)) || r !== null && typeof r == "object" && !r.isValid && ((c = r.error) == null ? void 0 : c.type) === M.HasToken)
      throw new ge();
    if (this.tokenRegex && r instanceof Array && ce(
      r,
      (u) => {
        var d;
        return typeof u == "string" && (s == null ? void 0 : s.test(u)) || typeof u == "object" && !u.isValid && ((d = u.error) == null ? void 0 : d.type) === M.HasToken;
      }
    ))
      throw new ge();
    switch (t.type) {
      case w.String:
        return Vt(r);
      case w.Number:
        return Et(r, !!t.ignoreEmpty);
      case w.Array:
        return Ro(r, t.subtype ?? w.Any, !!t.ignoreEmpty);
      case w.Bool:
        return Pt(r);
      case w.Date:
        return Ot(r);
      case w.Any:
        return r instanceof Array && r.length === 1 ? r[0] : r;
      default:
        throw new le();
    }
  }
}
function Vt(e) {
  if (K(e))
    return "";
  if (e instanceof Array) {
    if (e.length === 1)
      return Vt(e[0]);
    throw new be("array", "string");
  }
  if (e instanceof Date)
    return v(e).toString();
  if (e instanceof l)
    return e.toString();
  if (typeof e == "object")
    throw new be("object", "string");
  return typeof e == "boolean" ? e ? "TRUE" : "FALSE" : e.toString();
}
function Et(e, r) {
  if (K(e) || e === "")
    return r ? null : new l(0);
  if (e instanceof l)
    return e.isNaN() ? new l(0) : e;
  if (typeof e == "number")
    return isNaN(e) ? new l(0) : new l(e);
  if (e instanceof Array) {
    if (e.length === 1)
      return Et(e[0], r);
    throw new be("array", "number");
  }
  if (e instanceof Date)
    return v(e);
  if (typeof e == "string") {
    if (e.toLowerCase() === "true")
      return new l(1);
    if (e.toLowerCase() === "false")
      return new l(0);
  }
  if (typeof e == "object")
    throw new be("object", "number");
  const t = +e.valueOf();
  if (isNaN(t))
    throw new le();
  return new l(t);
}
function Pt(e) {
  if (e == null || typeof e == "string" && !e.trim())
    return !1;
  if (typeof e == "boolean")
    return e;
  if (e instanceof Array) {
    if (e.length === 1)
      return Pt(e[0]);
    throw new be("array", "boolean");
  }
  if (e instanceof l)
    return !e.eq(new l(0));
  if (typeof e == "number")
    return e !== 0;
  if (typeof e == "string") {
    const r = se(e);
    if (!r.isNaN())
      return !r.eq(new l(0));
    if (e.toLowerCase() === "true")
      return !0;
    if (e.toLowerCase() === "false")
      return !1;
    throw new be("string", "boolean");
  }
  if (e instanceof Date) {
    const r = v(e);
    return !r.isNaN() && !r.eq(new l(0));
  }
  if (typeof e == "object")
    throw new be("object", "boolean");
  return !!e;
}
function Ot(e) {
  if (K(e) || e === "")
    return new l(NaN);
  if (e instanceof Array) {
    if (e.length === 1)
      return Ot(e[0]);
    throw new be("array", "date");
  }
  if (e instanceof Date) {
    if (isNaN(e.valueOf()))
      throw new le();
    return v(e);
  }
  if (typeof e == "number") {
    if (isNaN(e))
      throw new le();
    return new l(e);
  }
  if (e instanceof l) {
    if (e.isNaN())
      throw new le();
    return e;
  }
  if (typeof e == "string") {
    const r = +e;
    if (!isNaN(r))
      return new l(r);
    const t = ue(e);
    if (t && !t.isNaN())
      return t;
  }
  throw typeof e == "object" ? new be("object", "date") : new le();
}
function Ro(e, r, t) {
  if (K(e))
    return null;
  if (typeof e == "object" && !K(e) && e.canBeResolved === !1)
    throw new De();
  let n = e;
  if (e instanceof Array || (n = [e]), ce(n, (s) => {
    var i;
    return typeof s == "object" && s.isValid === !1 && ((i = s.error) == null ? void 0 : i.type) === M.TableValueCannotBeResolved;
  }))
    throw new Ce();
  if (ce(n, (s) => {
    var i;
    return typeof s == "object" && s.isValid === !1 && ((i = s.error) == null ? void 0 : i.type) === M.ValueCannotBeResolved;
  }))
    throw new De();
  if (ce(n, (s) => {
    var i;
    return typeof s == "object" && s.isValid === !1 && ((i = s.error) == null ? void 0 : i.type) === M.TokenCannotBeResolved;
  }))
    throw new Ve();
  if (ce(n, (s) => {
    var i;
    return typeof s == "object" && s.isValid === !1 && ((i = s.error) == null ? void 0 : i.type) === M.HasToken;
  }))
    throw new ge();
  if (n instanceof Array)
    switch (r) {
      case w.String:
        return n.map((s) => {
          try {
            return Vt(s);
          } catch {
            return null;
          }
        }).filter((s) => s !== null);
      case w.Bool:
        return n.map((s) => {
          try {
            return Pt(s);
          } catch {
            return null;
          }
        }).filter((s) => s !== null);
      case w.Number:
        return n.map((s) => {
          try {
            return Et(s, t);
          } catch {
            return null;
          }
        }).filter((s) => s !== null);
      case w.Date:
        return n.map((s) => {
          try {
            return Ot(s);
          } catch {
            return null;
          }
        }).filter((s) => s !== null);
      case w.Any:
        return n;
      default:
        throw new le();
    }
  throw new le();
}
class br {
  constructor(r) {
    f(this, "formulaFunctionEvaluator");
    this.tokenRegexStr = r, this.formulaFunctionEvaluator = new vo(this.tokenRegexStr);
  }
  evaluate({ expressions: r, values: t, tables: n, partialFieldIds: s, tokenCanBeResolved: i = !0, fieldConfigurations: o }) {
    var d, p, h, g, D, N, T, F;
    r = r.map((y) => (y.root = y.root ? new je(y.root) : y.root, y));
    const a = vt(mr(r)), c = [], u = {
      populatedFieldId: -1,
      currentIdx: -1,
      fieldValues: t,
      tokenRegex: this.tokenRegexStr,
      tables: n,
      partialFieldIds: s,
      tokenCanBeResolved: !!i,
      fieldConfigurations: o == null ? void 0 : o.reduce((y, b) => (y.set(b.id, b), y), /* @__PURE__ */ new Map())
    };
    for (const y of a) {
      u.populatedFieldId = y.populatedFieldId;
      const b = Ut(y.populatedFieldId, n), I = !b && ((p = (d = u.fieldConfigurations) == null ? void 0 : d.get(y.populatedFieldId)) != null && p.multiple) ? 1 : ((h = t.get(y.populatedFieldId)) == null ? void 0 : h.length) ?? 1, x = { fieldId: u.populatedFieldId, results: [] }, V = (g = u.fieldConfigurations) == null ? void 0 : g.get(u.populatedFieldId);
      for (let Y = 0; Y < I; Y++) {
        u.currentIdx = b ? Y : -1;
        let H = { isValid: !0, fromFormula: !0 };
        try {
          if (H = ve(y.root, u, this.formulaFunctionEvaluator), H.result instanceof Array && H.result.length === 1 && (H.result = H.result[0]), H.isValid) {
            const q = H.result, Q = Rt(H.result, u, V);
            if (!b && (V != null && V.multiple) && Q instanceof Array) {
              for (const oe of Q)
                x.results.push({ isValid: !0, result: oe, fromFormula: !0 });
              break;
            } else
              H.result = Q;
            q !== "" && H.result === "" && (H.isValid = !1, H.error = { type: M.TypeNotMatch, params: [yt(q)] });
          }
        } catch (q) {
          q instanceof G && (H = { isValid: !1, error: { type: q.type, params: q.args } });
        }
        x.results.push(H);
      }
      c.push(x);
      const C = u.fieldValues.get(u.populatedFieldId) ?? [];
      for (let Y = 0; Y < x.results.length; Y++)
        x.results[Y].isValid ? C[Y] = x.results[Y].result : !x.results[Y].isValid && (((D = x.results[Y].error) == null ? void 0 : D.type) === M.HasToken || ((N = x.results[Y].error) == null ? void 0 : N.type) === M.ValueCannotBeResolved || ((T = x.results[Y].error) == null ? void 0 : T.type) === M.TokenCannotBeResolved || ((F = x.results[Y].error) == null ? void 0 : F.type) === M.TableValueCannotBeResolved) ? C[Y] = x.results[Y] : C[Y] = "";
      C.length = x.results.length, u.fieldValues.set(u.populatedFieldId, C);
    }
    return c;
  }
  evaluateByTriggerFields({
    expressions: r,
    values: t,
    triggerFields: n,
    tables: s,
    additionalFieldIds: i,
    partialFieldIds: o,
    tokenCanBeResolved: a = !0,
    rowChangedTableIds: c,
    fieldConfigurations: u
  }) {
    var D, N, T, F, y, b, I, x;
    r = r.map((V) => (V.root = V.root ? new je(V.root) : V.root, V));
    const d = go(r, n ?? [], t, s, i, c), p = vt(d.map((V) => V.expression)), h = [], g = {
      populatedFieldId: -1,
      currentIdx: -1,
      fieldValues: t,
      tokenRegex: this.tokenRegexStr,
      tables: s,
      partialFieldIds: o,
      tokenCanBeResolved: !!a,
      fieldConfigurations: u == null ? void 0 : u.reduce((V, C) => (V.set(C.id, C), V), /* @__PURE__ */ new Map())
    };
    for (const V of p) {
      const C = d.find((W) => W.expression.populatedFieldId === V.populatedFieldId);
      if (!C)
        continue;
      g.populatedFieldId = V.populatedFieldId;
      const Y = Ut(V.populatedFieldId, s), H = !Y && ((N = (D = g.fieldConfigurations) == null ? void 0 : D.get(V.populatedFieldId)) != null && N.multiple) ? 1 : Math.max(((T = t.get(V.populatedFieldId)) == null ? void 0 : T.length) ?? 1, 1), q = { fieldId: g.populatedFieldId, results: [] }, Q = (F = g.fieldConfigurations) == null ? void 0 : F.get(g.populatedFieldId);
      for (let W = 0; W < H; W++) {
        const Pe = ((C == null ? void 0 : C.all) || (C == null ? void 0 : C.indices) && C.indices.indexOf(W) >= 0) && (!C.ignoreIndices || C.ignoreIndices.indexOf(W) === -1);
        let L = { isValid: !0, fromFormula: !!Pe };
        if (Pe) {
          g.currentIdx = Y ? W : -1;
          try {
            if (L = ve(V.root, g, this.formulaFunctionEvaluator), L.result instanceof Array && L.result.length === 1 && (L.result = L.result[0]), L.isValid) {
              const _ = L.result, ot = Rt(L.result, g, Q);
              if (!Y && (Q != null && Q.multiple) && ot instanceof Array) {
                for (const Nr of ot)
                  q.results.push({ isValid: !0, result: Nr, fromFormula: !0 });
                break;
              } else
                L.result = ot;
              _ !== "" && L.result === "" && (L.isValid = !1, L.error = { type: M.TypeNotMatch, params: [yt(_)] });
            }
          } catch (_) {
            _ instanceof G && (L = { isValid: !1, error: { type: _.type, params: _.args } });
          }
        } else
          L.result = (y = t.get(C.expression.populatedFieldId)) == null ? void 0 : y[W];
        q.results.push(L);
      }
      h.push(q);
      const oe = g.fieldValues.get(g.populatedFieldId) ?? [];
      for (let W = 0; W < q.results.length; W++)
        q.results[W].isValid ? oe[W] = q.results[W].result : !q.results[W].isValid && (((b = q.results[W].error) == null ? void 0 : b.type) === M.HasToken || ((I = q.results[W].error) == null ? void 0 : I.type) === M.ValueCannotBeResolved || ((x = q.results[W].error) == null ? void 0 : x.type) === M.TokenCannotBeResolved) ? oe[W] = q.results[W] : oe[W] = "";
      oe.length = q.results.length, g.fieldValues.set(g.populatedFieldId, oe);
    }
    return h;
  }
}
function Ut(e, r) {
  return ce(Array.from(r.values()), (t) => t.indexOf(e) !== -1);
}
const Qo = (e) => {
  let { expressions: r, values: t, tableFields: n, fieldConfigurations: s } = JSON.parse(e);
  return t = new Map(Object.entries(t).map(([i, o]) => [+i, o])), n = new Map(Object.entries(n).map(([i, o]) => [+i, o])), new br().evaluate({ expressions: r, values: t, tables: n, fieldConfigurations: s });
}, Xo = (e) => {
  let { expressions: r, values: t, triggerFields: n, tableFields: s, fieldConfigurations: i } = JSON.parse(e);
  return t = new Map(Object.entries(t).map(([o, a]) => [+o, a])), s = new Map(Object.entries(s).map(([o, a]) => [+o, a])), new br().evaluateByTriggerFields({ expressions: r, values: t, triggerFields: n, tables: s, fieldConfigurations: i });
};
function ve(e, r, t) {
  var s, i;
  r.currentExpression = e;
  let n;
  switch (e.type) {
    case X.Operator:
      n = t.evaluate(e.term, e.children ?? [], r);
      break;
    case X.FieldById:
      n = t.evaluate("FIELD", e.children ?? [], r);
      break;
    case X.Operand:
      n = { isValid: !0, result: e.term };
      break;
    case X.Array:
      if (e.term && !e.children)
        n = { isValid: !0, result: e.term };
      else {
        const o = ((s = e.children) == null ? void 0 : s.map((c) => ve(c, r, t))) ?? [], a = o.find((c) => !c.isValid);
        a ? n = a : n = { isValid: !0, result: o.map((c) => c.result) };
      }
      break;
    case X.Factor:
      ((i = e.children) == null ? void 0 : i.length) !== 1 ? n = { isValid: !1, error: { type: M.InvalidExpression } } : n = ve(e.children[0], r, t);
      break;
    default:
      n = { isValid: !1, error: { type: M.InvalidExpression } };
      break;
  }
  return r.currentExpression = e, n;
}
export {
  be as CannotCastTypeError,
  Jo as DivByZeroError,
  M as EvaluationRuntimeErrorType,
  G as FormulaError,
  br as FormulaEvaluator,
  je as FormulaExpressionASTTreeNode,
  X as FormulaExpressionNodeType,
  Oe as FormulaFieldType,
  vo as FormulaFunctionEvaluator,
  w as FormulaFunctionParameterType,
  ge as HasTokenRuntimeError,
  Dr as InvalidCriterionError,
  le as InvalidParameterRuntimeError,
  Ce as TableValueCannotBeResolvedError,
  Ve as TokenCannotBeResolvedError,
  ne as TriggerType,
  De as ValueCannotBeResolvedError,
  yi as areSameType,
  xi as boolCompare,
  At as ceiling,
  v as convertDateToSerialNumber,
  te as convertSerialNumberToDate,
  xt as countif,
  we as eq,
  Qo as evaluate,
  Xo as evaluateByTriggerFields,
  go as filterFormulasToRun,
  mr as filterNoLoopExpressions,
  kt as floor,
  Ee as gt,
  et as gte,
  jo as isDateString,
  $o as isInteger,
  K as isNullOrUndefined,
  xe as isNumberString,
  wt as lt,
  mt as lte,
  Vi as numCompare,
  se as parseNumber,
  ue as parseValue,
  Wt as processArg,
  fr as processArguments,
  $e as replace,
  Ie as resetTime,
  He as round,
  pr as roundDown,
  dr as roundUp,
  vt as sortFormulaExpressions,
  Ei as strCompare,
  wr as sumif,
  ae as truncNumber,
  Ro as validateAndNormalizeArrayValue,
  Pt as validateAndNormalizeBoolValue,
  Ot as validateAndNormalizeDateValue,
  Et as validateAndNormalizeNumberValue,
  Vt as validateAndNormalizeStringValue,
  bi as validateParameters,
  yt as valueToString
};
//# sourceMappingURL=lfEvaluator.js.map

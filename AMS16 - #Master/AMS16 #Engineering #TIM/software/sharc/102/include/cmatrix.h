/************************************************************************
 *
 * cmatrix.h
 *
 * (c) Copyright 2003-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.10 $
 ************************************************************************/

/*
 * The header file matrix.h defines the prototypes for the functions in
 * the complex matrix library.
 *
 * The functions supported by the complex matrix library are:
 *
 *     cmatmadd     - complex matrix matrix addition
 *     cmatmmlt     - complex matrix matrix multiplication
 *     cmatmsub     - complex matrix matrix subtraction
 *     cmatsadd     - complex matrix scalar addition
 *     cmatsmlt     - complex matrix scalar multiplication
 *     cmatssub     - complex matrix scalar subtraction
 *
 * Synopsis:
 *
 *     #include <cmatrix.h>
 *
 *     complex_float *cmatmaddf(complex_float output[][],
 *                              const complex_float x_input[][],
 *                              const complex_float y_input[][],
 *                              int rows, int columns);
 *
 *     complex_float *cmatmmltf(complex_float output[][],
 *                              const complex_float x_input[][],
 *                              const complex_float y_input[][],
 *                              int x_rows, int x_columns, int y_columns);
 *
 *     complex_float *cmatmsubf(complex_float output[][],
 *                              const complex_float x_input[][],
 *                              const complex_float y_input[][],
 *                              int rows, int columns);
 *
 *     complex_float *cmatsaddf(complex_float output[][],
 *                              const complex_float input[][],
 *                              complex_float scalar, int rows, int columns);
 *
 *     complex_float *cmatsmltf(complex_float output[][],
 *                              const complex_float input[][],
 *                              complex_float scalar, int rows, int columns);
 *
 *     complex_float *cmatssubf(complex_float output[][],
 *                              const complex_float input[][],
 *                              complex_float scalar, int rows, int columns);
 *
 *
 *
 *     complex_double *cmatmadd(complex_double output[][],
 *                              const complex_double x_input[][],
 *                              const complex_double y_input[][],
 *                              int rows, int columns);
 *
 *     complex_double *cmatmmlt(complex_double output[][],
 *                              const complex_double x_input[][],
 *                              const complex_double y_input[][],
 *                              int x_rows, int x_columns, int y_columns);
 *
 *     complex_double *cmatmsub(complex_double output[][],
 *                              const complex_double x_input[][],
 *                              const complex_double y_input[][],
 *                              int rows, int columns);
 *
 *     complex_double *cmatsadd(complex_double output[][],
 *                              const complex_double input[][],
 *                              complex_double scalar, int rows, int columns);
 *
 *     complex_double *cmatsmlt(complex_double output[][],
 *                              const complex_double input[][],
 *                              complex_double scalar, int rows, int columns);
 *
 *     complex_double *cmatssub(complex_double output[][],
 *                              const complex_double input[][],
 *                              complex_double scalar, int rows, int columns);
 *
 *
 *
 *     complex_long_double *cmatmaddd(complex_long_double output[][],
 *                              const complex_long_double x_input[][],
 *                              const complex_long_double y_input[][],
 *                              int rows, int columns);
 *
 *     complex_long_double *cmatmmltd(complex_long_double output[][],
 *                              const complex_long_double x_input[][],
 *                              const complex_long_double y_input[][],
 *                              int x_rows, int x_columns, int y_columns);
 *
 *     complex_long_double *cmatmsubd(complex_long_double output[][],
 *                              const complex_long_double x_input[][],
 *                              const complex_long_double y_input[][],
 *                              int rows, int columns);
 *
 *     complex_long_double *cmatsaddd(complex_long_double output[][],
 *                              const complex_long_double input[][],
 *                              complex_long_double scalar, int rows, int columns);
 *
 *     complex_long_double *cmatsmltd(complex_long_double output[][],
 *                              const complex_long_double input[][],
 *                              complex_long_double scalar, int rows, int columns);
 *
 *     complex_long_double *cmatssubd(complex_long_double output[][],
 *                              const complex_long_double input[][],
 *                              complex_long_double scalar, int rows, int columns);
 */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* cmatrix.h */
#endif

#ifndef __CMATRIX_DEFINED
#define __CMATRIX_DEFINED

#include <complex.h>

#if defined(__cplusplus)
extern "C" {
#endif

/* *************************  cmatmadd ***********************
   complex_float *cmatmaddf(complex_float output[][],
                            const complex_float x_input[][],
                            const complex_float y_input[][],
                            int rows, int columns);

   complex_double *cmatmadd(complex_double output[][],
                            const complex_double x_input[][],
                            const complex_double y_input[][],
                            int rows, int columns);

   complex_long_double *cmatmaddd(complex_long_double output[][],
                            const complex_long_double x_input[][],
                            const complex_long_double y_input[][],
                            int rows, int columns);
*/

          /* --- Prototype(s) for cmatmaddf --- */

#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatmaddf_nonSIMD")
#endif
   complex_float *cmatmaddf(complex_float *_z,
                      const complex_float *_x,
                      const complex_float *_y, int _r, int _s);

          /* --- Prototype(s) for cmatmaddd --- */

   complex_long_double *cmatmaddd(complex_long_double *_z,
                      const complex_long_double *_x,
                      const complex_long_double *_y, int _r, int _s);

          /* --- Prototype(s) for cmatmadd --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatmaddf_nonSIMD")
#else
              _Pragma("linkage_name _cmatmaddf")
#endif
#else  /* __DOUBLES_ARE_FLOATS__ */
              _Pragma("linkage_name _cmatmaddd")
#endif

   complex_double *cmatmadd(complex_double *_z,
                      const complex_double *_x,
                      const complex_double *_y, int _r, int _s);


/* *************************  cmatmmlt ***********************
   complex_float *cmatmmltf(complex_float output[][],
                            const complex_float x_input[][],
                            const complex_float y_input[][],
                            int x_rows, int x_columns, int y_columns);

   complex_double *cmatmmlt(complex_double output[][],
                            const complex_double x_input[][],
                            const complex_double y_input[][],
                            int x_rows, int x_columns, int y_columns);

   complex_long_double *cmatmmltd(complex_long_double output[][],
                            const complex_long_double x_input[][],
                            const complex_long_double y_input[][],
                            int x_rows, int x_columns, int y_columns);
*/

          /* --- Prototype(s) for cmatmmltf --- */

   complex_float *cmatmmltf(complex_float *_z,
                      const complex_float *_x,
                      const complex_float *_y, int _r, int _s, int _t);

          /* --- Prototype(s) for cmatmmltd --- */

   complex_long_double *cmatmmltd(complex_long_double *_z,
                      const complex_long_double *_x,
                      const complex_long_double *_y, int _r, int _s, int _t);

          /* --- Prototype(s) for cmatmmlt --- */

#if defined(__DOUBLES_ARE_FLOATS__)
              _Pragma("linkage_name _cmatmmltf")
#else
              _Pragma("linkage_name _cmatmmltd")
#endif

   complex_double *cmatmmlt(complex_double *_z,
                      const complex_double *_x,
                      const complex_double *_y, int _r, int _s, int _t);


/* *************************  cmatmsub ***********************
   complex_float *cmatmsubf(complex_float output[][],
                            const complex_float x_input[][],
                            const complex_float y_input[][],
                            int rows, int columns);

   complex_double *cmatmsub(complex_double output[][],
                            const complex_double x_input[][],
                            const complex_double y_input[][],
                            int rows, int columns);

   complex_long_double *cmatmsubd(complex_long_double output[][],
                            const complex_long_double x_input[][],
                            const complex_long_double y_input[][],
                            int rows, int columns);
*/

          /* --- Prototype(s) for cmatmsubf --- */

#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatmsubf_nonSIMD")
#endif
   complex_float *cmatmsubf(complex_float *_z,
                      const complex_float *_x,
                      const complex_float *_y, int _r, int _s);

          /* --- Prototype(s) for cmatmsubd --- */

   complex_long_double *cmatmsubd(complex_long_double *_z,
                      const complex_long_double *_x,
                      const complex_long_double *_y, int _r, int _s);

          /* --- Prototype(s) for cmatmsub --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatmsubf_nonSIMD")
#else
              _Pragma("linkage_name _cmatmsubf")
#endif
#else  /* __DOUBLES_ARE_FLOATS__ */
              _Pragma("linkage_name _cmatmsubd")
#endif

   complex_double *cmatmsub(complex_double *_z,
                      const complex_double *_x,
                      const complex_double *_y, int _r, int _s);


/* *************************  cmatsadd ***********************
   complex_float *cmatsaddf(complex_float output[][],
                            const complex_float input[][],
                            complex_float scalar, int rows, int columns);

   complex_double *cmatsadd(complex_double output[][],
                            const complex_double input[][],
                            complex_double scalar, int rows, int columns);

   complex_long_double *cmatsaddd(complex_long_double output[][],
                            const complex_long_double input[][],
                            complex_long_double scalar, int rows, int columns);
*/

          /* --- Prototype(s) for cmatsaddf --- */

#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatsaddf_nonSIMD")
#endif
   complex_float *cmatsaddf(complex_float *_z,
                      const complex_float *_x,
                      complex_float _a, int _r, int _s);

          /* --- Prototype(s) for cmatsaddd --- */

   complex_long_double *cmatsaddd(complex_long_double *_z,
                       const complex_long_double *_x,
                       complex_long_double _a, int _r, int _s);

          /* --- Prototype(s) for cmatsadd --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatsaddf_nonSIMD")
#else
              _Pragma("linkage_name _cmatsaddf")
#endif
#else  /* __DOUBLES_ARE_FLOATS__ */
              _Pragma("linkage_name _cmatsaddd")
#endif

   complex_double *cmatsadd(complex_double *_z,
                       const complex_double *_x,
                       complex_double _a, int _r, int _s);


/* *************************  cmatsmlt ***********************
   complex_float *cmatsmltf(complex_float output[][],
                            const complex_float input[][],
                            complex_float scalar, int rows, int columns);

   complex_double *cmatsmlt(complex_double output[][],
                            const complex_double input[][],
                            complex_double scalar, int rows, int columns);

   complex_long_double *cmatsmltd(complex_long_double output[][],
                            const complex_long_double input[][],
                            complex_long_double scalar, int rows, int columns);
*/

          /* --- Prototype(s) for cmatsmltf --- */

   complex_float *cmatsmltf(complex_float *_z,
                      const complex_float *_x,
                      complex_float _a, int _r, int _s);

          /* --- Prototype(s) for cmatsmltd --- */

   complex_long_double *cmatsmltd(complex_long_double *_z,
                      const complex_long_double *_x,
                      complex_long_double _a, int _r, int _s);

          /* --- Prototype(s) for cmatsmlt --- */

#if defined(__DOUBLES_ARE_FLOATS__)
              _Pragma("linkage_name _cmatsmltf")
#else
              _Pragma("linkage_name _cmatsmltd")
#endif

   complex_double *cmatsmlt(complex_double *_z,
                      const complex_double *_x,
                      complex_double _a, int _r, int _s);


/* *************************  cmatssub ***********************
   complex_float *cmatssubf(complex_float output[][],
                            const complex_float input[][],
                            complex_float scalar, int rows, int columns);

   complex_double *cmatssub(complex_double output[][],
                            const complex_double input[][],
                            complex_double scalar, int rows, int columns);

   complex_long_double *cmatssubd(complex_long_double output[][],
                            const complex_long_double input[][],
                            complex_long_double scalar, int rows, int columns);
*/

          /* --- Prototype(s) for cmatssubf --- */

#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatssubf_nonSIMD")
#endif
   complex_float *cmatssubf(complex_float *_z,
                      const complex_float *_x,
                      complex_float _a, int _r, int _s);

          /* --- Prototype(s) for cmatssubd --- */

   complex_long_double *cmatssubd(complex_long_double *_z,
                       const complex_long_double *_x,
                       complex_long_double _a, int _r, int _s);

          /* --- Prototype(s) for cmatssub --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#if defined(__NOSIMD__)
              _Pragma("linkage_name _cmatssubf_nonSIMD")
#else
              _Pragma("linkage_name _cmatssubf")
#endif
#else  /* __DOUBLES_ARE_FLOATS__ */
              _Pragma("linkage_name _cmatssubd")
#endif

   complex_double *cmatssub(complex_double *_z,
                       const complex_double *_x,
                       complex_double _a, int _r, int _s);

#if defined(__cplusplus)
}
#endif

#endif /* __CMATRIX_DEFINED */
